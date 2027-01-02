# 07 — Sicurezza

## 1. Autenticazione (JWT)

- Login **a due step**: `POST /api/public/login` (preflight) → se l'utente ha
  una sola clinica ritorna `direct` con token; se ne ha più di una ritorna
  `choose` con le opzioni, e si conferma con `POST /api/public/login/confirm`. Dalla 0.25.0 può seguire la verifica
  in due passaggi (#73, sotto): le risposte `second_factor` ed `enroll` non portano alcun token.
- Il **JWT** (JJWT, HS512) porta nei claim: `sub` (providerId), `clinicId`,
  `schemaName`, `role`, `tenantName` e, solo se presenti, `platformRoles` (§2, ruoli di
  piattaforma). È la fonte del tenant (vedi [06-Multitenancy](06-Multitenancy.md)).
- **Token dell'ambiente di prova dello studio (#70)**: rilasciato solo a partire da un token
  reale (`POST /api/sandbox/session`), porta `originSchema`/`originProviderId`, scade **non
  dopo** il token d'origine e non porta ruoli di piattaforma. Il filtro usa l'origine solo se lo
  schema del token è davvero l'ambiente di prova di quello studio. Il ritorno allo studio non
  passa dal server: il frontend riprende la sessione reale conservata, quindi un token di prova
  non si converte mai in uno reale.
- `JwtService` firma/valida; `JwtAuthenticationFilter` popola il contesto.
- Password con hashing sicuro; cambio obbligatorio al primo accesso
  (`password_temporary`).

### Verifica in due passaggi (#73) — 0.25.0, ✅ in collaudo

- **Come funziona** — dopo la password giusta, chi ha la verifica attiva scrive il codice di 6 cifre di un'app sul
  telefono (TOTP, RFC 6238). Fino ad allora non c'è nessuna sessione: il server dà solo un passaggio in sospeso, di
  breve durata e usabile una volta.
- **Chi la deve usare** — negli studi veri è obbligatoria di partenza, con **7 giorni** per attivarla. Il titolare
  decide, per tutto l'account, se è obbligatoria o a scelta per medici e igienisti e per segreteria e assistenti, i
  giorni per attivarla e la durata del dispositivo ricordato; per titolare e amministratori è sempre obbligatoria.
  Allentare una regola chiede il codice del titolare e resta nel registro. Negli studi di prova è facoltativa; nella
  demo condivisa e nell'ambiente di prova di uno studio non c'è.
- **La persona** — la verifica vale per una persona in un account: chi lavora in più sedi la attiva una volta, chi
  lavora in due account in ognuno.
- **Protezione dei dati** — segreto dell'app cifrato con la chiave dell'account; codici di recupero e di attivazione
  salvati solo come impronta; un codice vale una volta; limiti ai tentativi. Il codice QR si disegna nel browser.
- **Dispositivo ricordato** — cookie `HttpOnly`, `Secure`, `SameSite=Strict` con un valore casuale registrato sul
  server, quindi revocabile: si toglie tra l'altro al cambio password, con «Esci da tutti i dispositivi»,
  all'azzeramento e dopo i PIN sbagliati. Il titolare e gli amministratori scrivono il codice a ogni accesso.
- **Recupero** — 8 codici di recupero, validi una volta; in mancanza, «Azzera verifica» del titolare, che dà un codice di
  attivazione valido 24 ore. Il titolare rimasto fuori passa dall'assistenza, che ne verifica l'identità.
- **Avvisi e registro** — la persona riceve un'e-mail quando la verifica si attiva, cambia o si azzera e quando si usa
  un codice di recupero. Il livello di accesso (`PASSWORD` o `MFA`) entra nel token e nel registro degli accessi.
- **Accesso con impronta o volto (Passkey)**: 📋 per dopo.

### Sessioni e blocco dello schermo (#118)

Il JWT non è più l'unica prova di accesso: dietro ogni login c'è una **sessione sul server**.

- **Registro** — `dentalcare.auth_sessions`: una riga per sessione (utente, e-mail, ruolo, tenant), con scadenza assoluta (default
  **14 ore**, `app.auth.session-hours`), stato del blocco, hash del token di rinnovo e **user agent**
  del browser. L'indirizzo IP **non** si registra. Nel registro dei token ruotati,
  `dentalcare.auth_session_retired`, si tiene solo l'impronta del token sostituito.
- **Conservazione** — ogni notte (04:45, `app.auth.session-purge.cron`) un job cancella le sessioni
  scadute o chiuse da più di **24 ore** (`app.auth.session-purge.retention-hours`), con e-mail, ruolo e
  user agent, insieme alle impronte dei loro token sostituiti; le impronte più vecchie della durata di
  una sessione si cancellano comunque. Una riga resta al più la durata della sessione più 24 ore più
  l'attesa del job: circa 2 giorni e mezzo dal login nel caso peggiore. Nel log solo i conteggi.
- **Token di accesso** — il JWT di §1 dura **15 minuti** (`app.auth.access-ttl-ms=900000`), porta in
  più il claim `sid` (la sessione) e il frontend lo tiene **solo in memoria**: niente
  `localStorage`, quindi uno script iniettato non lo trova.
- **Token di rinnovo** — cookie `dc_session`, `HttpOnly`, `SameSite=Strict`, `Path=/api/public/session`,
  `Secure` da `app.auth.cookie-secure` (`true`; `false` solo dove si risponde in HTTP: il collaudo
  e, finché risponde anche in HTTP, la vetrina con dati fittizi; con `false` il backend scrive un
  avviso all'avvio). Il frontend chiama `/api` dello stesso sito, così il cookie viaggia anche in
  sviluppo. Il cookie non è mai leggibile da JavaScript.
- **Rotazione e riuso** — a ogni rinnovo il token cambia. Il token appena sostituito vale ancora
  **30 secondi** (due schede che rinnovano insieme non si ostacolano, anche se le loro richieste
  arrivano in disordine e il token è già stato sostituito di nuovo); oltre, il suo riuso viene
  riconosciuto grazie a `auth_session_retired` come possibile furto e **tutta la famiglia di
  sessioni è revocata**.
- **CSRF** — la sicurezza HTTP ha CSRF spento, quindi gli endpoint a cookie
  (`/api/public/session/*`: rinnovo, blocco, sblocco, uscita) esigono l'header
  `X-DentalCare-Session: 1`, altrimenti `403`. Un modulo di un altro sito non può aggiungerlo, e
  `SameSite=Strict` impedisce comunque l'invio del cookie.
- **Blocco dello schermo** — dopo l'inattività (minuti per ruolo, in Impostazioni → Sistema:
  5, 10, 15, 30, 60, 120 oppure «mai») o con «Blocca ora» la sessione passa a *bloccata*: il
  browser scarta il token di accesso e il rinnovo risponde `423 SESSION_LOCKED`. Lo sblocco
  chiede il **PIN di 4 cifre** (hash **BCrypt** su `providers.lock_pin_hash`, mai il PIN in chiaro)
  o, senza PIN, la password. **5 tentativi sbagliati** revocano la sessione: serve di nuovo il
  login. Il blocco è vero, non solo grafico, perché senza token il browser non può chiamare il server.
  Il primo PIN si sceglie senza password solo nei **primi 10 minuti** dopo il login (la richiesta che
  compare all'accesso); dopo, e per cambiarlo, serve la password: chi trova un PC sbloccato non può
  scegliere un PIN valido per le sessioni future di un altro.
  Con una seduta in corso il blocco per inattività può restare sospeso, ma solo per la **durata massima**
  scelta dalla clinica (60-300 minuti, predefinita 180) dall'inizio della seduta: poi torna a valere.
- **Revoca** — le sessioni di un utente vengono revocate al cambio o al reset della password, quando
  il professionista viene disattivato e con «Esci da tutti i dispositivi»; l'amministratore può
  azzerare il PIN di un utente. Le altre schede e gli altri dispositivi escono al rinnovo successivo.
- **Demo pubblica condivisa** — l'account della vetrina è usato da molti visitatori: il blocco è
  sempre «mai» e il PIN non esiste (un PIN scelto da uno chiuderebbe fuori gli altri). Il
  token del servizio AI (`SYSTEM`) e quelli degli agenti vocali restano sul vecchio schema, legati a
  `app.jwt.expiration-ms`.
- **Limite noto** — il server controlla lo stato della sessione **solo al rinnovo**. Un token di accesso
  già emesso resta valido lato server fino a **15 minuti** dopo un blocco o una revoca. I JWT emessi prima
  del rilascio della funzione non sono revocabili e valgono fino alla loro scadenza naturale.

## 2. Autorizzazione (ruoli)

Ruoli (enum `dentalcare.provider_role`): `tenant_admin`, `admin`, `dentist`,
`hygienist`, `orthodontist`, `surgeon`, `assistant`, `secretary`, `other`.

`SecurityConfig` (matchers principali):

| Path | Regola |
|------|--------|
| `/api/public/**` | permitAll |
| `/api/internal/**` | permitAll (rete interna) |
| `/api/tenant-admin/**` | `hasRole('TENANT_ADMIN')` |
| `/api/admin/**` | `hasAnyRole('ADMIN','TENANT_ADMIN')` |
| `/api/appointments/*/session/**` | `CLINICAL_WRITE_ROLES` (#62) |
| `POST /api/treatment-plans/*/items/*/remove` | `CLINICAL_WRITE_ROLES` (#61) |
| `PUT`/`DELETE /api/services/*/tooth-outcome` | `CLINICAL_WRITE_ROLES` (#65): la mappa prestazione → stato del dente è configurazione clinica; lettura libera |
| `/api/patients/*/episodes/**` | `CLINICAL_WRITE_ROLES`, **anche in lettura** (#67): la segreteria non vede il clinico |
| `/api/academy/admin/**` | `hasRole('ACADEMY_EDITOR')`, ruolo di piattaforma (#69) |
| `PUT`/`POST`/`DELETE /api/settings/**` | `hasAnyRole('ADMIN','TENANT_ADMIN')` (#97, #115): le impostazioni della clinica le cambia l'amministratore; la lettura è libera |
| `/api/providers/{id}/presence`, `/preferences`, tariffe personali | il professionista stesso o l'amministratore (`PRESENCE_NOT_OWNER`, `PREFERENCES_NOT_OWNER`, `PRICES_NOT_OWNER`, #98-#99) |
| token `voice_agent` (Giulia, #100) | solo gli endpoint di `VoiceAgentScope` (pazienti, disponibilità, creazione/spostamento/stato/avviso degli appuntamenti) e solo la clinica del biglietto |
| ogni altra | authenticated |

`CLINICAL_WRITE_ROLES` = `DENTIST`, `HYGIENIST`, `ORTHODONTIST`, `SURGEON`, `ADMIN`,
`TENANT_ADMIN`. `ADMIN` è dentro perché è il ruolo dell'utenza demo e del service account;
separarli è il lavoro di #27.

I controlli di autorizzazione sono **sempre** lato server, mai delegati al
frontend. `401` = non autenticato, `403` = non autorizzato.

### Ruoli di piattaforma (#69)

Alcuni ruoli non appartengono a un tenant: oggi solo `academy_editor`, chi scrive le lezioni
dell'Academy (condivise da tutti i workspace). Stanno in `dentalcare.platform_role_grants`,
indicizzati per e-mail, e si assegnano solo da configurazione (`app.academy.editor-emails`,
letta all'avvio): **nessun amministratore di tenant può concederli**.

Al login `PlatformRoleService.rolesFor()` li mette nel claim `platformRoles`, e il filtro JWT
li trasforma in authority (`ROLE_ACADEMY_EDITOR`), accettando solo nomi `^[a-z_]+$`. Non
vengono **mai** concessi a un utente di un workspace demo, né all'account demo condiviso:
chiunque può registrarsi, e nessuno deve poter modificare i contenuti di tutti con una
registrazione.

> **`tenant_admin` vs `admin`:** `tenant_admin` è il proprietario dell'account,
> amministra **tutte** le cliniche/sedi del proprio tenant (non esiste un ruolo di
> amministratore per singola sede). `admin` è legacy/di servizio (tenant demo +
> service-token n8n). Terminologia completa in
> [06-Multitenancy §1.1](06-Multitenancy.md).

**Titolare che è anche professionista (#126 S1, 0.10.0, ✅ in collaudo).** La qualifica clinica
del titolare resta una sola; la capacità di amministrare l'account è a parte, nella colonna
`is_tenant_admin` dei professionisti di ogni tenant (`true` per le righe `tenant_admin`), con
`clinical_role_answered_at` per la risposta alla domanda del primo accesso. Negli studi veri il
titolare risponde una volta sola a «Sei anche un professionista?»: con *Dentista* o *Igienista*
lavora con quella qualifica e ha in più l'amministrazione; con *No*, o finché non risponde, **non è
mai clinico** (decisione D3), né in lettura né in scrittura, e per i dati clinici vale come la
segreteria. Il blocco dello schermo segue la qualifica (D4). **Entra** in una sede e **Aggiungiti
come admin** lo fanno entrare sempre da titolare, non prenotabile; le righe «admin» create prima
da *Entra* si riallineano all'avvio, al login, al rinnovo e allo sblocco, con una voce nel registro
degli accessi. Nelle prove gratuite, nella demo condivisa e negli ambienti di prova il titolare non
ha `ROLE_TENANT_ADMIN` (0.10.1, #204). Restano da decidere, nel registro della #126: utenti `admin`
negli studi veri, export completi per il titolare non professionista, ambito del titolare dentista
in una sede «per medico».

### Autorizzazione atti clinici server-side (#62)

La compilazione della Scheda di seduta costituisce un **atto clinico formale** con valenza probatoria.
In precedenza il pulsante era solo nascosto alla segreteria nell'interfaccia utente (client-side).

Con l'intervento #62:
- La rotta `/api/appointments/{id}/session/**` è blindata lato server su `CLINICAL_WRITE_ROLES` (`DENTIST`, `HYGIENIST`, `ORTHODONTIST`, `SURGEON`, `TENANT_ADMIN`). Qualsiasi invocazione diretta da parte di `secretary` o `assistant` viene intercettata dal filtro di sicurezza e respinta con HTTP 403 Forbidden.
- **Guardie di stato della seduta**: prima di registrare esiti, `SessionService` verifica lo stato dell'appuntamento, rifiutando operazioni su appuntamenti chiusi (`SESSION_ALREADY_CLOSED`), annullati (`SESSION_CANCELLED`) o mancati (`SESSION_NO_SHOW`).
- **Attribuzione certa dell'autore**: il campo `performed_by_provider_id` viene estratto tassativamente dal token JWT dell'operatore connesso, non dai parametri della richiesta. Se un professionista effettua la seduta per un collega, l'atto è registrato a nome dell'esecutore reale.

Dalla 0.26.0 (#244, ✅ in collaudo) **«Eseguita per errore»** è riservata ai clinici: il dentista corregge le proprie
prestazioni e, con una spiegazione obbligatoria e un avviso al collega, quelle di un collega sui pazienti che segue;
l'igienista solo le proprie. La segreteria, l'assistente, il titolare non clinico e chi è entrato con l'accesso d'urgenza
non possono. La correzione entra nel registro degli accessi (`treatment_plan_item.correct`), e alla segreteria il
riquadro «Da rivedere» della fatturazione non mostra il motivo clinico.

### Visibilità del listino per ruolo

Oltre ai matcher di rotta, il **catalogo prestazioni** è filtrabile per ruolo a
livello di dato. Ogni categoria (`service_categories`) può dichiarare in
`allowed_roles` (CSV di `provider_role`) quali ruoli possono selezionare le sue
prestazioni; `ServiceCatalogService.findAll()` applica il filtro sul ruolo del
**JWT**, esposto da `TenantContext.getCurrentRole()`, mai da input client.

Regole:
- categoria senza `allowed_roles` = nessun vincolo, visibile a tutti (fallback
  conservativo: un tenant non configurato si comporta come prima);
- `secretary`, `admin`, `tenant_admin` **non filtrano mai** — selezionano
  prestazioni per conto di chiunque;
- è un filtro di *visibilità/usabilità* del listino, non un confine di sicurezza
  sui dati clinici: quello resta lo schema-per-tenant + i matcher di rotta.

Configurabile dall'amministratore in *Prestazioni → Categorie*.

### Visibilità pazienti per ruolo (#42) — enforcement server-side

`AccessScopeService.resolveProviderFilter()` è la **regola unica** che decide, lato
server, quali pazienti/appuntamenti un chiamante può vedere, guidata da
`clinics.patient_visibility_mode` ([06-Multitenancy §6](06-Multitenancy.md)):

- ruolo **non clinico** (segreteria/admin) → il `providerId` passato resta un filtro
  facoltativo di comodo;
- ruolo **clinico** + modalità `shared` → nessun filtro: tutti i pazienti della **sede**;
- ruolo **clinico** + `per_provider` (default) → forzato ai **propri**, ignorando
  qualunque `providerId` proposto dal client.

Usata da `PatientController` (`findAll`/`findById`) e da `AppointmentService`. **Chiude
il gap per cui `?providerId=` era un filtro deciso dal client**: ora è un confine
deciso dal server dal ruolo del JWT, non un parametro fidato. La costante dei ruoli
clinici è unica (`RoleConstants.MEDICAL_ROLES`), non più duplicata tra servizi.

### Confine «per medico» esteso alle risorse cliniche (#24) — 0.6.4

Fino alla 0.6.3 il confine `per_provider` copriva l'**elenco** e la **scheda** del
paziente; le sotto-risorse cliniche aperte per identificativo (diario, odontogramma,
anamnesi, episodi, diagnosi, prescrizioni, documenti e analisi, piani di cura, seduta,
strumenti clinici del Copilot) restavano raggiungibili. La 0.6.4 estende il confine a
**tutte** queste risorse:

- `AccessScopeService.requirePatientVisible` è il controllo unico di visibilità del
  singolo paziente; `PatientScopeInterceptor` lo applica alle rotte elencate in
  `ClinicalPathCatalog`. A un medico che non è di riferimento e non ha un appuntamento
  con quel paziente la risposta è **404** (non 403: non si rivela l'esistenza del
  paziente). L'**igienista** vede la cartella dei pazienti che tratta.
- **Fuori dal catalogo clinico**, lo stesso confine (decisione del committente del
  02/12/2026) vale anche per: le voci del piano usate da prenotazione e preventivo
  (`schedulable-items`, `estimable-items` in `TreatmentPlanService`); modifica, foto,
  archivio, ripristino e cancellazione dell'anagrafica (`PatientService`,
  `PatientDeletionService`), con archivio e ripristino in blocco che saltano i pazienti
  non visibili; gli strumenti clinici del Copilot, che con la persona demo usano
  l'identità della persona per decidere la visibilità (le registrazioni restano a nome
  dell'utente vero, #25).
- **Non cambiano** la visibilità condivisa (`shared`), il titolare e l'amministratore;
  la segreteria resta fuori dai dati clinici (403, #67).

Il confine è stato **collaudato il 03/12/2026** con le utenze demo (#24): un dentista vede i soli
pazienti con cui ha un rapporto di cura o un appuntamento, e su quello senza rapporto la scheda e gli
episodi rispondono 404, con gli appuntamenti filtrati dal server.

I seguiti della revisione finale della 0.6.4 sono stati in parte chiusi nella 0.6.9 (#182, #183, sotto);
la #181 e la #186 sono chiuse nella 0.21.0.

Dalla 0.25.1 (#243, ✅ in collaudo) l'odontogramma, il riepilogo, lo storico e le diagnosi di un paziente nel cestino non si
leggono finché non lo si ripristina.

### Confine «per medico»: prenotazioni, preventivi, urgenza e assistente (#181, #186) — 0.21.0, ✅ in collaudo

Con la visibilità «per medico» il confine vale ora anche fuori dalla cartella:

- **Prenotazioni, preventivi e visite di controllo** seguono il paziente, anche dal Copilot: medico e igienista lavorano
  sui pazienti che seguono. L'autore di un preventivo lo stabilisce il server.
- **Accesso d'urgenza:** un dentista apre fino a sera la cartella di un paziente che non segue. Servono i dati del paziente e
  un motivo; legge tutto e scrive solo nel Diario clinico. Titolare, medico di riferimento e segreteria ricevono un
  avviso (la segreteria senza il motivo). Le ricerche hanno un limite orario.
- **Assistente alla poltrona:** vede solo le sedute in corso dei professionisti con cui lavora, indicati dal titolare; il
  medico può farla entrare per una seduta o per la giornata. Fatture e visite di controllo le restano chiuse.
- **Messaggi «non trovato»** senza identificativi del paziente (#186).
- Accessi d'urgenza, ingressi delle assistenti e cambi di «con chi lavora» sono nel registro degli accessi.

### Confine «per medico»: registro degli accessi, autore e bozze orfane (#182, #183) — 0.6.9

La 0.6.9 chiude due difetti della revisione finale della 0.6.4.

- **Un solo rifiuto nel registro (#182).** Il rifiuto del confine è ora un'eccezione propria
  (`PatientNotVisibleException`, sempre 404 per il client). Il registro degli accessi scrive **un
  solo evento DENIED** con la regola `scope:per_provider` e il percorso, indicando il paziente anche
  quando il percorso non lo nomina (piano nuovo, paziente nel corpo). Prima download e stream
  segnavano una lettura «riuscita» prima del 404, mentre letture e scritture respinte e i rifiuti
  degli strumenti del Copilot non lasciavano alcun evento. Download e stream controllano ora la
  visibilità **prima** della lettura anticipata: se il registro non scrive o il controllo non si può
  fare, la risposta è 503, non una lettura non tracciata.
- **Autore con l'utente vero (#182).** I preventivi creati dal Copilot e i contatti dei richiami
  vanno a nome dell'**utente vero** (`authorProviderIdOrNull()`), non della persona dell'«Anteprima
  ruolo». Il medico di riferimento di un paziente nuovo creato con la persona resta, per scelta del
  committente del 03/12/2026, la persona.
- **Regola di visibilità in un punto solo (#183).** La regola «per medico» era scritta in cinque
  punti, con copie che divergevano. Ora un solo frammento (`AccessScopeService.visibleToProviderSql`)
  serve controllo, filtro delle bozze, elenco e scheda dei pazienti e filtro dei richiami; un test su
  PostgreSQL dimostra che le vie danno gli stessi pazienti e un altro controlla che il codice non ne
  abbia altre copie.
- **Bozze orfane (#183).** Una bozza su un paziente che il medico non vede più spariva da «Note da
  firmare» senza avviso. Ora resta nell'elenco con l'etichetta «paziente non più visibile» e senza
  collegamento alla cartella; il riquadro della dashboard la conta. Solo l'**autore** la apre, ne
  legge il testo e può firmarla (con conferma) o annullarla con un motivo, anche se non è abbandonata;
  dopo la firma non può più aprirla né annullarla. Il resto della cartella di quel paziente resta
  chiuso (404).

### Anteprima ruolo: l'autore resta l'utente vero (#25) — 0.6.4

Il selettore delle persone demo diventa **«Anteprima ruolo»**: cambia la vista e la
risposta del Copilot, non il token. Quando la persona scelta non è l'utente collegato,
un avviso ricorda che le registrazioni vanno a nome dell'utente vero. Lato server la
questione era già chiusa — l'autore di un atto si ricava sempre dal token (vedi
*Autorizzazione atti clinici server-side* sopra) — e la persona vale solo per il Copilot
e per l'Amministratore degli ambienti di prova. L'intestazione dell'avviso su telefoni e
tablet è stata sistemata nella 0.6.5.

### Intestazione fattura decisa dal server (#44)

Analogamente, `InvoiceService.createFromEstimate` non accetta più `issuerType`/`providerId`
dal client: legge `clinics.billing_mode` e decide l'intestazione (`studio` → fattura
dello studio; `provider` → parcella al medico del preventivo). Un esito fiscale non
dipende da un parametro client.

## 3. Cifratura campo-per-campo (GDPR art. 32) — #7

Dati personali sensibili cifrati **a riposo**, con **chiavi derivate
per-tenant**, così che un breach del solo database non esponga il chiaro.

> Questa sezione descrive la **meccanica**. Le **motivazioni** delle scelte
> (modello di minaccia, perché il nome resta in chiaro, alternative scartate,
> roadmap TDE) sono in [11 — Cifratura dati & GDPR](11-Data-Encryption.md).

### Primitive (`security/crypto`)
- **`TenantEncryptionService`**:
  - `enc_key = HKDF-SHA256(masterKey, salt=schema, info="dental-enc-v1", 32)` →
    `AES-256-GCM` (IV random 12B, tag 128 bit), output `Base64(iv‖ct‖tag)`.
  - `blindIndex(value, schema)`: `HMAC-SHA256` su chiave HKDF **separata**
    (`info="dental-blind-idx-v1"`), normalizzazione `trim().toUpperCase`, output
    esadecimale → **ricerca esatta** su dato cifrato.
  - HKDF (RFC 5869) implementato su `javax.crypto.Mac`, **senza BouncyCastle**.
- **`MasterKeyProvider`**: astrazione della master key (seam per HashiCorp
  **Vault** futuro). Oggi `ConfigMasterKeyProvider` legge la chiave dalla config
  e fa **fail-fast** (avvio bloccato) se assente / non-hex / lunghezza errata.

### Campi cifrati
| Campo | Colonne | Ricerca |
|-------|---------|---------|
| `patients.birth_date` | `birth_date_enc` (età calcolata in Java, TZ `Europe/Rome`) | — |
| `patients.fiscal_code` | `fiscal_code_enc` + `fiscal_code_idx` | esatta (blind index) |
| `invoices.patient_fiscal_code` (snapshot) | `patient_fiscal_code_enc` | — |

`first_name`/`last_name` restano in chiaro (ricerca anagrafica full-text) —
limite noto e accettato. Le colonne plaintext sono **mantenute** (azzerate dai
write al cutover, `DROP` rimandato dopo verifica prod).

### Rollout stadiato
`dual-write` → `migrate` (endpoint idempotente `POST /api/admin/encryption/migrate`,
tenant-scoped, ritorna `{"birthDate":N,"fiscalCode":M}`) → `cutover` (lettura da
`_enc`, ricerca via `_idx`, viste su `_enc`). Le viste `v_patient_*` espongono le
colonne `_enc`/`_idx`, mai il plaintext.

### Master key — gestione
Dev: `backend/config/application.properties` (gitignored). Prod:
`config/application-prod.properties` montata sul server (placeholder non-hex nei
file versionati → fail-fast finché non impostata). **Chiave prod diversa da
dev.** Perdita della chiave = dati cifrati **irrecuperabili**. Generazione:
`openssl rand -hex 32`.

### Documenti dell'archivio (#78, 0.20.0, ✅ in collaudo)
Ogni file scritto nell'archivio è cifrato con una chiave derivata per account (AES-256-GCM a segmenti); i file già
presenti si cifrano con un lavoro notturno. Motivazioni e formato in [11 §3.1](11-Data-Encryption.md).

## 4. Altre misure

- **Tipo dei file riconosciuto dal contenuto** (#214, 0.19.0, ✅ in collaudo) per documenti e foto dei profili; dalla
  0.20.0 gli ZIP che contengono programmi sono rifiutati.
- **Professionisti:** profilo e ruolo li modificano titolare e amministratore, con il controllo sul server; le altre
  figure hanno la scheda in sola lettura (0.13.3).
- **Regola del browser sui contenuti (CSP) attiva** e stili serviti da Oravelys: l'applicazione non carica programmi da
  siti esterni (#211, 0.21.0, ✅ in collaudo).
- **Correzioni di sicurezza** #210 e #216 (0.13.3) e #211 (0.21.0), ✅ in collaudo; seguiti in #212, #213 e #215, 📋.
- **«Anteprima ruolo» applicata dal server** (#236, 0.23.4, ✅ in collaudo): i dati visibili sono quelli della persona scelta;
  le operazioni restano a nome di chi è entrato.
- **CORS** controllato; **HTTPS** in produzione.
- Segreti fuori dal repo (config esterne gitignored) e fuori dall'immagine
  Docker (montati a runtime).
- Callback del servizio AI firmati **HMAC** (`HmacVerifier`).
- Nessun dato sensibile nei log; stack trace non esposti in prod.
- Validazione input server-side (Bean Validation, `@ValidFiscalCode`).
- **Limiti per IP sugli endpoint pubblici (#69)** — `PublicRateLimitFilter`, finestra
  scorrevole in memoria: registrazione 5 all'ora, login e conferma login 20 ogni 5 minuti,
  recupero password 5 all'ora. Oltre: `429 RATE_LIMITED` con `Retry-After`. L'IP del client
  (`ClientIpResolver`) legge `X-Forwarded-For` **solo** se la richiesta arriva da un proxy
  interno, e da destra: le voci a sinistra le scrive il client e non valgono nulla.
- **Registrazione pubblica dell'ambiente di prova (#69)** — tetto giornaliero di registrazioni;
  campo esca (honeypot) che fa scartare in silenzio le richieste automatiche; consensi
  obbligatori. A un indirizzo già registrato la risposta è **identica** a quella di una
  registrazione nuova, e l'e-mail dice all'utente che ha già un ambiente: la pagina non rivela
  quali indirizzi esistono.
- **Scadenza della prova (#69)** — un workspace demo scaduto risponde `403 DEMO_EXPIRED` sia al
  login sia ai token già emessi ([06-Multitenancy §8.1](06-Multitenancy.md#81-workspace-demo-per-medico-69)).
- **Prova gratuita fuori dalla produzione (#70)** — la registrazione di prova è aperta a chiunque;
  dove ci sono pazienti reali resta spenta (`app.demo-workspace.public-registration=false`) e il
  sito rimanda all'istanza di prova. L'ambiente di prova degli studi invece sta in produzione:
  vi si entra solo da autenticati ([06-Multitenancy §8.3](06-Multitenancy.md#83-ambiente-di-prova-di-uno-studio-cliente-70)).
- **Link «Prova ora» dell'Academy** — solo rotte interne dell'applicazione: il server rifiuta
  URL esterni o protocol-relative, e il frontend naviga solo dentro l'app. Il testo delle
  lezioni (markdown) passa dalla sanitizzazione di Angular.

## 5. Postura regolatoria (AI Act, MDR, GDPR)

La piattaforma è oggi in **stato dimostrativo**: nessuno studio la usa su pazienti reali.
Questo determina il regime applicabile.

- **AI Act** — si applica quando un sistema è immesso sul mercato o messo in servizio.
  Finché Oravelys è una demo con dati fittizi gli obblighi non sono ancora scattati;
  scattano **tutti insieme al primo paziente reale**. Per questo la conformità è
  organizzata come **gate di go-live** e non come scadenza di calendario: vedi i criteri
  in [Release 1.x §29](../03-Product-Roadmap/Release-1.x.md#29-criteri-go-live--gate-1).
- **Perimetro non high-risk** — Copilot e assistente vocale sono AI **amministrative**:
  obblighi di trasparenza (art. 50), AI literacy (art. 4), governance, registro AI,
  policy d'uso. Il confine da non superare: un'AI che suggerisce diagnosi, terapia o
  priorità clinica cambia classificazione.
- **MDR** — il modulo di analisi radiologica è probabile Medical Device Software e resta
  **disattivato in produzione clinica** fino alla marcatura CE
  ([Release 2.x](../03-Product-Roadmap/Release-2.x.md)). La separazione tecnica del modulo
  è ciò che rende dimostrabile quale parte del prodotto è soggetta a MDR.
- **GDPR** — cifratura a riposo già attiva (§3); DPIA, informative, DPA con i fornitori
  AI, diritti dell'interessato: Release 1.x.
- **L. 132/2025** — il paziente ha diritto di essere informato dell'uso dell'AI in sanità;
  la decisione resta al professionista.

Il dettaglio dei controlli di supervisione umana implementati (conferma obbligatoria delle
scritture del Copilot, tracciabilità della versione dei modelli, distinzione tra output AI
e osservazione umana) è in [04-AI](04-AI.md).

## 6. Roadmap sicurezza

**Release 1.x** (prerequisiti di go-live):
- **audit trail clinico** append-only — accessi, letture, scritture, export.
  Modello probatorio, taglio Tier 1/Tier 2 e decisioni di design aperte in
  [13-Audit-Trail](13-Audit-Trail.md); l'entità nel modello dati in
  [12-Clinical-Record-Model §4](12-Clinical-Record-Model.md#4-audit-trail);
- **MFA** per professionisti e amministratori: ✅ in collaudo (#73, 0.25.0), vedi §1;
- verifica end-to-end della segregazione dei ruoli, con test automatici;
- **integrità dei documenti**: verifica del tipo reale ✅ in collaudo (#214, 0.19.0), file doppi riconosciuti
  dall'impronta (0.20.0); scansione malware da fare;
- test cross-tenant automatici;
- **pen test** e restore test documentati.

**Successive:**
- **difesa in profondità dell'isolamento a livello DB** (Row Level Security o
  ruoli Postgres per-tenant): oggi l'isolamento cross-tenant è **applicativo**
  (schema dal JWT + prefissatura query), senza rete DB — vedi
  [06-Multitenancy §3.2](06-Multitenancy.md);
- ~~**guardia di cancellazione tenant/clinica** con export imposto + token + copia
  in retention + soft-delete/grace period (#47)~~ — **fatta**, vedi
  [06-Multitenancy §7.2](06-Multitenancy.md);
- limiti per IP **condivisi fra più istanze** del backend: oggi il contatore è in memoria
  (#69), adeguato a una sola istanza;
- `VaultMasterKeyProvider` (rotazione/gestione centralizzata chiavi);
- Slice 2b cifratura: `phone` / `email` / `address` (normalizzazione blind index dedicata);
- `DROP` delle colonne plaintext dopo verifica prod prolungata;
- valutazione TDE / cifratura del volume per il dato a riposo su disco e backup
  (vedi [11-Data-Encryption §6](11-Data-Encryption.md));
- SSO OIDC/SAML per clienti enterprise.
