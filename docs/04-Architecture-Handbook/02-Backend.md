# 02 — Backend (Spring Boot)

## 1. Panoramica

API REST Spring Boot 4.2 su Java 25 (dalla 0.23.1, #231, ✅ in collaudo; prima 3.5). Architettura **layered** classica con DTO
separati dalle entity. Persistenza prevalentemente via SQL esplicito
(`NamedParameterJdbcTemplate`), non ORM: scelta deliberata per controllo su
query multi-tenant e viste. JPA/Hibernate è presente ma limitato a 6 entity.

## 2. Struttura dei package

```
com.dentalcare
├── config/       configurazioni Spring, EstimateSchemaInitializer (patch schema)
├── controller/   REST controllers (~29) + controller/ai
├── dto/          record di request/response (Java records)
├── entity/       6 entity JPA: Appointment, Clinic, Patient, Provider, TenantUser, User
├── exception/    eccezioni applicative + GlobalExceptionHandler
├── mapper/       conversione entity/row ↔ DTO (dove serve)
├── security/     JWT, TenantContext, SecurityConfig, crypto/
├── service/      logica applicativa (~40 service) + service/ai, service/demo e
│                 service/academy (ambiente di prova, #69)
├── util/         helper (es. TempPasswordGenerator)
└── validation/   Bean Validation custom (@ValidFiscalCode)
```

## 3. Flusso di una richiesta

```
HTTP → JwtAuthenticationFilter (valida token, popola SecurityContext + TenantContext)
     → Controller (@Valid DTO, delega)
     → Service (@Transactional, logica, TenantContext.validatedSchema())
     → NamedParameterJdbcTemplate (SQL su schema tenant) → PostgreSQL
     ← DTO ← mapping row → JSON
```

## 4. Controller

Sottili: ricevono/restituiscono DTO, validano con `@Valid`, delegano al service,
usano status HTTP coerenti (201 + `Location` in creazione, 204 in delete). Nessuna
logica di business. Esempi: `PatientController`, `AppointmentController`,
`AppointmentSessionController` (scheda di seduta ed esecuzione prestazioni),
`EstimateController`, `InvoiceController` (fatture, acconti, note di credito),
`TreatmentPlanController`, `TreatmentItemCorrectionController` e `TreatmentItemCorrectionNoticeController` («Eseguita
per errore», #244: anteprima con `GET` e conferma con `POST` su
`/api/treatment-plans/{planId}/items/{itemId}/correction`, avvisi su `/api/treatment-item-corrections`),
`OdontogramController`, `ProductController` (magazzino),
`RecallController` (richiami), `ErrorExplanationController` (spiegazione AI errori),
`CopilotController`, `ChatController`, `TenantAdminController`,
`ClinicSettingsController` (dati della clinica corrente, orari, documenti, modalità di fatturazione, codice e
limite di Giulia, WhatsApp; da #117 niente elenco né creazione di cliniche, che stanno solo in
`TenantAdminController`), `ClinicChairController` (poltrone della clinica corrente, #115),
`ProviderPresenceController` (orari e assenze dei professionisti, #99), `ProviderPreferencesController` e
`ProviderPriceOverrideController` (impostazioni e tariffe personali, #96, #98), `AppointmentNoticeController`
(avvisi al paziente, #111), `VoiceIdentifyController` (riconoscimento della clinica per Giulia, #100),
`EpisodeController` (storico episodi, #67), `DemoController` (stato e ripristino del
workspace demo, #69), `SandboxController` (ambiente di prova dello studio, #70), `AcademyController` e `AcademyAdminController` (lezioni, progressi e
redazione dell'Academy, #69).

`AppointmentController` espone anche `GET /availability`: data la durata (e facoltativi professionista, paziente,
giorno di partenza), `AppointmentService.findAvailability()` restituisce gli slot liberi a passi di slot (#90), dentro
le presenze del professionista (#99), con la prima poltrona attiva libera dell'anagrafica (#115) e senza
sovrapposizioni con appuntamenti non cancellati (`starts_at < candidateEnd AND ends_at > candidateStart`). Le stesse
regole valgono in creazione e spostamento, anche per Copilot e Giulia. `GET /{id}/whatsapp-link` prepara il link
`wa.me` del promemoria o dell'annullamento; `POST /{id}/notify` manda l'e-mail (usato da Giulia).

## 5. Service

Contengono la logica e le transazioni. Pattern ricorrenti:
- `private String s()` → `TenantContext.validatedSchema()` (schema tenant validato regex).
- SQL con parametri bindati (`MapSqlParameterSource`), mai concatenazione di input.
- Mapping riga→DTO in metodi `mapXxxRow`.
- Lettura anagrafica pazienti via viste (`v_patient_dashboard`,
  `v_patient_clinical_card`, `v_patient_estimates_summary`).
- `SessionService`: orchestra la transizione della seduta clinica (`loadSession`,
  `recordOutcomes`, `closeSession`, `openItems`, `removeSuspendedItem`) garantendo
  la consistenza relazionale e l'audit dell'autore reale dell'atto clinico. Da #65 propone
  nella scheda lo stato che la prestazione lascia sul dente e, se il medico lo conferma, lo
  scrive in odontogramma con autore e seduta; da #67 apre l'episodio **prima** di scrivere
  gli esiti quando la visita non è mai passata da «in corso».
- `PlanItemApplicabilityService` (#66): un solo controllo, usato da tutte le vie che mettono
  una prestazione in un piano di cura (FDI, prestazione attiva, posizione, stato del dente,
  superfici). Tutti i problemi in un unico `422 SERVICE_NOT_APPLICABLE`.
- `EpisodeService`, `EpisodeSnapshotService`, `EpisodeDiffService` (#67): ciclo di vita degli
  episodi agganciato ai cambi di stato dell'appuntamento, fotografie canoniche con hash,
  differenze e riepilogo con una funzione pura.
- `DemoWorkspaceService` e `DemoSeedService` (#69): registrazione del workspace demo,
  caricamento dei dati di esempio (date spostate, campi cifrati ricalcolati con la chiave del
  tenant), ripristino e pulizia notturna (`DemoWorkspacePurgeScheduler`).
- `SandboxService` (#70): ambiente di prova dello studio, creato alla prima apertura, con
  scambio di token (identità d'origine, scadenza non oltre il token reale).
- `AcademyService`, `AcademyEditorService`, `AcademyContentInitializer` (#69): catalogo e
  avanzamento (sull'identità reale anche nell'ambiente di prova), redazione, caricamento del
  catalogo iniziale senza sovrascrivere.
- `InvoiceService`: gestisce l'intero ciclo documentale e calcola i numeri fattura mediante `nextProgressive(clinicId, year, prefix)` (#63) leggendo il valore massimo assegnato: in caso di eliminazione di una bozza, i numeri rimangono buchi storici senza causare collisioni sul vincolo `ux_invoices_number`.
- `ErrorExplanationService`: interroga il modello OpenAI (`error.humanize`) con
  cache locale in-memory e sanitizzazione preventiva di identificatori o dati sensibili.
- `ClinicChairService` (#115): anagrafica `clinic_chairs` della clinica corrente; `activeLabels()` è la sola fonte
  delle poltrone prenotabili (agenda, disponibilità, Copilot, Giulia); la rinomina aggiorna `appointments.chair_label`;
  una clinica senza poltrone parte da «Poltrona 1».
- `ProviderPresenceService` (#99): fasce orarie e assenze; `AppointmentService` rifiuta fuori presenza
  (`PROVIDER_NOT_PRESENT`) proponendo i primi orari liberi.
- `AppointmentNoShowScheduler` (#108): ogni notte (`app.appointments.no-show.cron`, 01:30) `markNoShows()` porta a
  `no_show` gli appuntamenti dei giorni precedenti senza esiti né visita avviata, con `status_auto_at` («automatico»);
  ogni scelta manuale lo azzera. `SessionService` porta a «In corso» quando si registrano esiti.
- `AppointmentNoticeService` (#111): `AppointmentService.create / reschedule / updateStatus('cancelled') / cancel`
  registrano un avviso in `appointment_notices` con l'origine (`gestionale`, `copilot` via `asCopilot()`, `giulia` dal
  token dell'agente vocale); conta solo l'ultimo avviso aperto per appuntamento. `AppointmentNotificationService`
  compone e-mail (`EmailService`) e testi WhatsApp; `WhatsAppLinks` costruisce i link `wa.me`; `WhatsAppSettingsService`
  legge attivo/modalità/numero della clinica e blocca i link con WhatsApp spento.
- `RecallMessagingService` (#111): invio del richiamo per e-mail e link WhatsApp, con registrazione del contatto.
- `PatientMailRouting` (#103): destinatario delle e-mail ai pazienti (con dati fittizi va a chi prova il programma).
- `InvoicePdfService` e `InvoiceDeliveryService` (#101): PDF del documento generato sul server e invio al paziente.
- `voice/*` (#100, #109): `VoiceClinicIdentificationService` (codice, numero chiamante, nome e città),
  `ClinicTicketService` (biglietto firmato), `VoiceAgentTokenService` (token `voice_agent` limitato da
  `VoiceAgentScope`), `VoiceAttemptLimiter`, `PatientPhoneIndexService` (indice HMAC dei numeri),
  `VoiceTrialQuotaService` (limite di Giulia negli studi di prova).

## 6. Persistenza e migrazioni a caldo

- **SQL-first**: `NamedParameterJdbcTemplate` su schema tenant. Le viste
  incapsulano join e aggregazioni ricorrenti.
- **JPA/Hibernate**: solo per 6 entity core; `ddl-auto=none`, `open-in-view=false`.
- **Migrazioni**: schema creato/aggiornato da `database/install.sql` (installer)
  + funzione `dentalcare.create_tenant()` per nuovi tenant + patch idempotente
  a runtime gestita da `EstimateSchemaInitializer` (vedi [06-Multitenancy](06-Multitenancy.md)).
  Le tabelle globali dello schema `dentalcare` aggiunte da #69 (registro tenant, Academy,
  ruoli di piattaforma) le crea `PlatformSchemaInitializer`, che gira per primo.
- **DDL transazionale e zero-downtime (#64)**: per prevenire risposte HTTP 500 durante il riavvio del backend, `EstimateSchemaInitializer` esegue l'aggiornamento delle viste (`v_agenda_daily`, `v_patient_dashboard`, etc.) in modalità DDL transazionale atomica (`replaceView()` in singola transazione PostgreSQL), garantendo che i client in volo non vedano mai oggetti mancanti.
- **Tabelle della cartella parodontale (#141, 0.8.0)**: create in ogni schema tenant **all'avvio** dalla stessa patch idempotente (`EstimateSchemaInitializer`, `PeriodontalSchema`), senza una patch del database a mano; i dati dimostrativi (D10) arrivano al primo avvio in sviluppo.

- **Documenti a flusso (#228, #78)**: i file passano dall'archivio al browser a pezzi, senza stare in memoria. Quelli grandi
  si caricano **a blocchi con ripresa** (protocollo tus 1.0.0): ogni blocco è cifrato prima di arrivare nell'archivio, senza
  copie in chiaro su disco. La cifratura è in [11-Data-Encryption](11-Data-Encryption.md).

## 7. DTO e validazione

- Request/response sono `record` Java. Nessuna entity JPA esposta.
- Bean Validation su DTO (`@NotBlank`, `@Email`, `@Size`, `@ValidFiscalCode`
  custom per il codice fiscale italiano — validatore in `validation/`).

## 8. Gestione errori (#51, #54, #58)

`GlobalExceptionHandler` (`@RestControllerAdvice`) centralizza e standardizza tutte
le risposte di errore nel contratto `{ code, message, fieldErrors? }`:
- `ResourceNotFoundException` e rotte inesistenti (`NoResourceFoundException`) → 404 (evita 500 spuri).
- `MethodArgumentNotValidException` → 400 con mappa degli errori di validazione per campo.
- Errori di integrità e conflitti di business → 409 con codici semantici espliciti:
  - Fatturazione: `INVOICE_ALREADY_CANCELLED`, `TREATMENT_PLAN_HAS_ISSUED_INVOICES`, `ESTIMATE_HAS_ISSUED_INVOICES`, `CANNOT_CANCEL_ISSUED_INVOICE`.
  - Seduta clinica: `SESSION_ALREADY_CLOSED`, `SESSION_CANCELLED`, `SESSION_NO_SHOW`, `SESSION_CHANGED`, `SESSION_ITEM_ALREADY_PERFORMED`.
  - Odontogramma (#243, 0.25.1): `ODONTOGRAM_CHANGED` (linguetta) e `SESSION_TEETH_CHANGED` (seduta), quando i denti sono cambiati dopo la lettura; la risposta porta i denti, chi li ha cambiati e quando.
  - «Eseguita per errore» (#244, 0.26.0): `ITEM_NOT_PERFORMED`, `CORRECTION_STALE` (prestazione, dente, piano o documenti cambiati dopo l'anteprima), `PLAN_CLOSED` (serve confermare la riapertura), `TOOTH_NOT_RESTORABLE`; `SESSION_ITEM_CORRECTED` per le operazioni che farebbero sparire una registrazione annullata.
  - Cartella parodontale (#242, 0.25.1): `PERIO_RISK_DATA_CHANGED`, quando un collega ha cambiato i dati per la classificazione; la cronologia si legge con `GET .../{examId}/risk-data/history`.
  - Episodi (#67): `EPISODE_ALREADY_OPEN`, `EPISODE_VISIT_ALREADY_OPEN` (con data e ora dell'altra visita), `EPISODE_VISIT_CLOSES_WITH_SESSION`, `EPISODE_ALREADY_CLOSED`, `EPISODE_AUTHOR_UNKNOWN`.
- Richiesta ben formata ma non ammessa → 422: `SERVICE_NOT_APPLICABLE` (#66, prestazione non applicabile al dente, con dente e motivo), come `SchedulingConstraintException`.
  - Agenda: `OFF_GRID` (#90), `PROVIDER_NOT_PRESENT` (#99), `PROVIDER_NOT_CLINICAL` (#95), `CHAIR_UNKNOWN` (#115),
    `VOICE_TRIAL_LIMIT` (#109), `NOTICE_STATUS_MISMATCH` (#100/#111), oltre a `CHAIR_CONFLICT`, `PROVIDER_CONFLICT`,
    `PROVIDER_LOCKED` (409).
  - Fatturazione: `DEPOSIT_EXCEEDS_ESTIMATE`, `DEPOSIT_DRAFT_PENDING` (#102), `INVOICE_NOT_SENDABLE` (#101).
- Permessi personali → 403: `PRESENCE_NOT_OWNER` (#99), `PREFERENCES_NOT_OWNER` (#98), `PRICES_NOT_OWNER`;
  `TRIAL_NO_ACCOUNTS` negli studi di prova (#87); `INVALID_SERVICE_KEY` per n8n.
- Operazione non consentita → 403 con codice: `DEMO_EXPIRED` (prova terminata, anche su token già emessi), `DEMO_ONLY`, `DEMO_OWNER_ONLY`, `DEMO_RESET_LIMIT` (#69); `SANDBOX_FROM_STUDIO_ONLY`, `SANDBOX_CUSTOMERS_ONLY`, `SANDBOX_USER_INACTIVE` (#70).
- Troppe richieste → 429: `RATE_LIMITED` (limiti per IP, con `Retry-After`), `DEMO_REGISTRATIONS_PAUSED` (tetto giornaliero delle registrazioni di prova).
- `EncryptionException` → 500 senza mai esporre plaintext o dettagli crittografici.
- Handler generico (`handleGeneric`): sanitizzato, non restituisce più `ex.getMessage()` grezzo al client in ambienti non-dev.
- **Errori intelligenti via AI (`POST /api/errors/explain`)**: endpoint dedicato che riscrive i messaggi d'errore tecnici in spiegazioni chiare e rimedi azionabili per l'operatore di studio.

## 9. Integrazioni server-side

- **n8n / Giulia** (#100): `POST /api/public/voice/identify` (header `X-N8N-Key`) riconosce la clinica e rilascia un
  biglietto firmato; `POST /api/public/service-token` con l'id dell'agente centrale e il biglietto rilascia un JWT
  `voice_agent` (ruolo segreteria) valido solo per quella clinica e limitato agli endpoint di `VoiceAgentScope`.
- **Posta**: `EmailService` (SMTP di Oravelys, oppure FakeSMTP su file in sviluppo) per fatture, richiami, avvisi
  e conferme di Giulia; le risposte vanno all'e-mail della clinica.
- **WhatsApp** (#111, modalità manuale): solo link `wa.me` aperti dal browser della clinica; nessuna chiamata a Meta.
- **Servizio AI Python**: chiamate outbound + callback firmati HMAC
  (`HmacVerifier`) per l'esito delle analisi immagini. Dalla 0.20.0 l'immagine viaggia nella richiesta.
- **SkedulAI** (#203, S1 e S2, 0.11.0, ✅ in collaudo): dopo un annullamento o uno spostamento il backend manda
  all'ottimizzatore una fotografia **pseudonimizzata** dell'agenda della sede, con codici nuovi a ogni chiamata e firma
  HMAC, e salva le proposte ricevute. Prima di ogni anteprima e di ogni conferma ricontrolla agenda, regole cliniche e
  impostazioni; se qualcosa è cambiato la proposta è superata. L'applicazione passa dai controlli abituali
  dell'agenda e da una conferma nel Copilot, mai automatica. Spento per predefinito, si accende per sede. Il servizio è in
  [dentalcare-skedul-ai](../07-Sottoprogetti/dentalcare-skedul-ai/README.md); privacy in D-127…D-130 del
  registro DPIA.
- **[OraInt](../07-Sottoprogetti/dentalcare-oraint/README.md)** (#142, 0.22.0, ✅ in collaudo con dati di esempio): il backend legge in sola lettura i totali per «Andamento
  dello studio». L'account viene dal contesto del server; escono solo totali, senza pazienti. Se il collegamento non è
  configurato, un account vero non vede la voce; demo e prove ricevono dati inventati, con un'etichetta.
  In OraInt c'è anche il primo calcolo di previsione (ore di poltrona delle prossime quattro settimane, 🔨 solo
  sviluppo), in un report riservato al titolare che in Oravelys non si vede ancora.
- **SSE**: streaming eventi (suggerimenti copilot, analisi documenti,
  eventi agenda) via `SseEmitterRegistry`.

## 10. Configurazione

Profili Spring:
- `default` (sviluppo locale);
- `coll` (collaudo, porta 8082, DB `dentalcare_coll`, bucket MinIO prefix `coll/`);
- `prod` (produzione, DB `dentalcare_prod`, bucket MinIO prefix `prod/`).

Porte d'ingresso (#69, #70), indipendenti: `app.registration.customer-enabled` (nuovo studio,
acceso), `app.demo-workspace.public-registration` (prova gratuita, spenta),
`app.demo-workspace.public-url` (istanza di prova dove mandare chi la chiede),
`app.sandbox.enabled` (ambiente di prova degli studi, spento), `app.academy.enabled`,
`app.academy.editor-emails`, `app.demo-workspace.*` (durata, pulizia, tetti giornalieri,
destinatario delle richieste di attivazione), `app.rate-limit.*`.

Cartella parodontale (#141, 0.8.0): `app.periodontal.*` — soglie di lettura (`pocket-mm`,
`deep-pocket-mm`, `mobility-flag`, `change-mm`), età (`min-age-years`, `adolescent-until-years`)
e `owner-confirm` (se acceso, anche il titolare del tenant conferma un esame, dichiarando albo e
numero). Ogni esame salva le soglie con cui è nato: cambiarle vale per gli esami nuovi. In
collaudo e in vetrina `APP_PERIODONTAL_OWNERCONFIRM=true` nei `docker-compose`.

Prezzi dei piani (#195, 0.10.0): tabella `dentalcare.plan_prices`, creata all'avvio da
`PlatformSchemaInitializer` con i valori iniziali (le modifiche fatte nel database restano), ed
endpoint pubblico in sola lettura `GET /api/public/plans` (piani e add-on visibili, cache pubblica di
5 minuti). Landing e registrazione leggono da lì gli importi, IVA esclusa; se la lettura non riesce
mostrano i valori iniziali. La modifica dei prezzi dall'amministrazione della piattaforma verrà dopo.

Documenti (#228, 0.19.0 e 0.20.0): `app.documents.*` — dimensione dei file e delle parti, limiti di lettura dei DICOM,
blocchi e giorni per riprendere un caricamento, spazio per account, cifratura dei file già presenti; `app.photos.max-kb`
per le foto dei profili. Limiti per tipo e scadenza dei caricamenti si cambiano anche da Impostazioni → Sistema → File e
spazio, entro i tetti dell'installazione.

Odontogramma e dashboard: `app.odontogram.removal-reason-required` (motivo obbligatorio per togliere un segno, 0.14.0),
`app.odontogram.mixed-under-age-years` (dentatura mista, 0.18.0), `app.periodontal.implant-pocket-mm` e
`app.periodontal.marker-stale-months` (segno «P», 0.18.0), `app.dashboard.stale-estimate-days` (preventivi fermi, 0.16.0).

Verifica in due passaggi (#73, 0.25.0): `app.second-factor.*` (interruttore `enabled`, durate, tentativi, avvisi) e il
limite `app.rate-limit.second-factor-per-5min`. Le regole di ogni account si scelgono in Impostazioni. La logica è nel
package `service/secondfactor`; vedi [07-Security §1](07-Security.md#1-autenticazione-jwt).

Accesso d'urgenza (#181, 0.21.0): `app.emergency-access.min-hours` e `app.emergency-access.max-searches-per-hour`.
Immagini DICOM (#228 F, 0.23.0): `app.documents.dicom.viewer-enabled`. Gateway AI (0.23.1): `app.llm-gateway.timeout` e
`app.llm-gateway.retry.*`, che sostituiscono le proprietà dei tentativi di Spring AI.

I segreti reali stanno in file esterni gitignored (`backend/config/` in dev,
`config/application-prod.properties` montata in prod), che sovrascrivono i default
del classpath. Vedi [08-DevOps](08-DevOps.md) e [09-Deployment](09-Deployment.md).
