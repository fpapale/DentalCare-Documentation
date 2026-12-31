# 03 — Frontend (Angular)

## 1. Panoramica

SPA Angular 21 con **standalone components** e **signals**. Styling
esclusivamente con **Tailwind CSS** (classi inline, nessun file CSS per
componente). Servita in produzione da nginx che fa da reverse proxy verso l'API.

## 2. Struttura

```
src/app/
├── core/          singleton: auth, interceptor, guard, services HTTP
│   └── services/  un service per dominio (patient, appointment, estimate,
│                  invoice, treatment-plan, odontogram, recall, product,
│                  copilot, chat, layout, ...)
├── shared/        componenti, pipe, direttive riutilizzabili
├── features/      una cartella per modulo funzionale
└── layout/        shell applicativa (menu, header, pannello destro)
```

## 3. Feature

`dashboard`, `agenda`, `pazienti`, `preventivi`, `fatturazione`, `magazzino`,
`richiami`, `prestazioni`, `impostazioni`, `admin-tenant`, `segretaria`, `login`,
`public`, `academy` (#69). Ogni feature è caricata in lazy loading per route.

Componenti condivisi introdotti di recente:
- `shared/components/odontogram-chart/` (#67): odontogramma in **sola lettura** per il
  confronto prima/dopo. Geometria, colori ed etichette stanno in
  `shared/odontogram/odontogram-render.ts`, usato anche dal tab Odontogramma editabile;
- `shared/components/odontogram-anatomic/` + `shared/odontogram/anatomy/` (#139, parte A): la **vista
  anatomica** dell'odontogramma, affiancata alla vista schematica nel tab editabile e nelle viste in sola
  lettura (storico episodi, scheda paziente della seduta). Ogni dente è disegnato dal lato vestibolare (con le
  radici) e dall'alto (occlusale), adulti e bambini. Il modulo `anatomy/` tiene geometria e dati generati; i
  disegni sono SVG di **Advanced Odontogram** (Zoltán Dul, licenza MIT), alleggeriti da uno strumento del repo
  applicativo (`frontend/tools/odontogram-anatomy/`), con licenza e `THIRD-PARTY-NOTICES` nel repo. La vista
  cambia solo il **disegno**, non i dati: condizioni, superfici, API e modello restano quelli della vista
  schematica. Un service ricorda la vista scelta sul dispositivo; dalla 0.8.0 (#196) la vista predefinita è
  **anatomica** (`odontogram-view-preference.service.ts`, `DEFAULT_VIEW`), ferma la memoria del dispositivo: chi ha
  già scelto una vista la ritrova. I disegni restano fuori dal ramo `master` (vetrina e produzione) finché non
  arrivano la conferma dell'autore e il parere legale (#194);
- `features/pazienti/parodontale-tab/` + `shared/periodontal/` (#141, 0.8.0): la **linguetta Parodontale**, nascosta
  alla segreteria. La logica di dominio sta in moduli puri e testati di `shared/periodontal/` (immissione rapida,
  griglia, indici, perdita di attacco, disegni, classificazione), senza AI; il tab monta griglia, riquadro del dente,
  riepilogo, dati di rischio, classificazione, confronto e il pulsante del PDF. Un segno **«P»** (`shared/odontogram/
  perio-marker.ts`) compare nell'odontogramma anatomico sul dente con sondaggio ≥ 6 mm o mobilità ≥ 2 nell'ultimo esame
  parodontale confermato che l'ha valutato (soglie di sistema, lette dal server); vedi [12-Clinical-Record-Model](12-Clinical-Record-Model.md);
- **odontogramma, parte B** (#139, dalla 0.14.0 alla 0.18.0): pannello del dente con lo storico, più superfici con una
  voce sola, livelli separati (stato, corona, endodonzia, da estrarre, superfici, reperti) e dentatura mista sotto i 12
  anni. In sola lettura per l'igienista;
- **correzioni a odontogramma, seduta e cartella parodontale** (#242, #243, 0.25.1, ✅ in collaudo): conflitto con un
  collega mostrato dente per dente, conferma all'uscita senza salvare, errore con «Riprova» se l'odontogramma non si
  carica, vista schematica usabile da telefono e tastiera; nell'immissione rapida del parodontale, conferma prima che i
  valori passino da un dente all'altro;
- **«Eseguita per errore»** (#244, 0.26.0, ✅ in collaudo): finestra in due passi, senza scelte già fatte, aperta dalla
  scheda di seduta (anche chiusa) e dal piano di cura; riquadro «Annullata» in seduta, piano e storico degli episodi;
  «Da rivedere» in Fatturazione e avvisi in entrambe le dashboard. Componenti in
  `shared/components/performed-correction/`;
- **visualizzatore dei documenti** (#228, 0.19.0): progetto a parte (`oravelys-viewer`), senza dipendenze dal framework,
  copiato nel frontend con le sue licenze; apre foto, PDF e modelli 3D, solo in consultazione. Dalla 0.20.0 mostra i segni
  delle note;
- **verifica in due passaggi** (#73, 0.25.0, ✅ in collaudo): passi nuovi nella pagina di accesso (codice, recupero,
  attivazione), voce nel menu dell'utente e regole in Impostazioni → Sistema → Sicurezza. Componenti in
  `shared/components/second-factor/`, logica pura e testata in `shared/second-factor/`. Il codice QR si disegna nel
  browser con `qrcode-generator` (MIT, copiata in `frontend/vendor/`);
- `core/uploads/` (#228 C, 0.20.0): coda dei caricamenti a blocchi, con ripresa e pannello nella shell;
- `features/dashboard/` (#219, 0.16.0): dashboard **«Quadrante»**, predefinita, e **classica**, scelta per account da chi
  amministra in Impostazioni → Clinica → Aspetto;
- `shared/components/episode-prompt/` + `core/services/episode-guard.service.ts` (#67): la
  richiesta di apertura dell'episodio, montata una volta nella shell. I componenti che salvano
  dati clinici chiamano `ensureEpisode(patientId)` **prima** del salvataggio; per i ruoli non
  clinici risolve subito `true`;
- `features/pazienti/episodi-tab/` (#67): tab «Storico episodi», nascosto alla segreteria;
- `features/academy/` (#69): home, lezione (markdown renderizzato con `marked` e sanitizzato da
  Angular, video con ripresa dal punto lasciato) ed editor delle lezioni con anteprima. Dalla 0.24.0 (#240,
  ✅ in collaudo) una risposta di «Chiedi all'Academy» si apre in una finestra senza menu (pagina
  `/academy/risposta`, con accesso e blocco dello schermo come il resto dell'Academy). I dati stanno nel
  `sessionStorage` di quella finestra, non in `localStorage`: la domanda è testo libero, e così la copia sparisce
  chiudendo la finestra; con un altro utente si cancella.
- `shared/components/patient-notice-prompt/` + `core/services/appointment-notice.service.ts` (#111): finestra
  «Avvisa il paziente», montata una volta nella shell come il prompt degli episodi; la aprono il nuovo appuntamento,
  la scheda paziente (spostamento, cancellazione), i pulsanti nelle risposte del Copilot e l'elenco «Da avvisare»
  della Dashboard.
- `core/services/whatsapp-config.service.ts` (#111): configurazione WhatsApp della clinica, condivisa e legata
  alla clinica dell'utente; vale come spenta finché il server non risponde (i link si chiedono dopo). Va letta, non
  caricata, dai metodi chiamati nei template (scrivere un signal durante il rendering dà NG0600).
- `features/agenda/`: colonne della vista Giorno dalle poltrone attive (`GET /api/appointments/chairs`), colonna
  degli orari `sticky`, colori per posizione, filtro delle poltrone in `localStorage` (#115).
- `features/impostazioni/`: schede della clinica in sei gruppi dalla 0.16.0 (Clinica, Professionisti, Agenda, Preventivi e
  fatture, Sistema, Personali), con griglia sulla larghezza del pannello (#207) e schede personali per
  medici e igienisti (#98); `features/admin-tenant/` è la pagina del titolare (*Amministrazione account*, #117).

## 4. Service HTTP

Un service Angular per dominio, che:
- incapsula le chiamate `HttpClient`, restituisce `Observable<T>`;
- tipizza request/response con interfacce allineate ai DTO backend;
- usa `environment.apiBaseUrl` come base configurabile per ambiente.

## 5. Layout a tre colonne

Layout: **menu laterale | contenuto centrale | pannello destro opzionale**
(KPI/indicatori/shortcut). Il pannello destro è gestito da `LayoutService`: ogni
feature registra un `TemplateRef` in `ngAfterViewInit` (`setRightPanel(tpl)`) e
lo pulisce in `ngOnDestroy` (`setRightPanel(null)`). Visibile solo da breakpoint
`lg` in su; se nessuno registra un template la colonna centrale si estende.

## 6. Cross-cutting

- **Interceptor HTTP**: aggiunge il JWT (Bearer), intercetta `401/403/500` per
  gestione centralizzata (sessione scaduta, accesso negato).
  Un `403 DEMO_EXPIRED` (#69) chiude la sessione e porta al login con il messaggio di
  prova terminata e la richiesta di attivazione.
- **Guard**: autenticazione e autorizzazione per ruolo (protezione aree
  amministrative). Per l'Academy: `academyEnabledGuard` (Academy accesa) e
  `academyEditorGuard` (ruolo di piattaforma nel token).
- **Porte d'ingresso e ambienti di prova (#69, #70)**: `AppModeService` legge una volta
  `/api/public/demo-config` (registrazione cliente, prova gratuita o suo indirizzo esterno,
  ambiente di prova degli studi, Academy, durata della prova). `/registrati` e `/prova` usano lo
  stesso componente con due moduli. Nella shell: badge «Ambiente demo · restano N giorni» o
  «Ambiente di prova», pulsante «Ambiente di prova» dagli studi veri e «Torna a …» da lì;
  `AuthService.enterSandbox/leaveSandbox` conservano e riprendono la sessione reale.
- **Locale**: registrata la locale `it` in `app.config.ts`
  (`registerLocaleData(localeIt)` + `LOCALE_ID='it'`), obbligatorio: senza,
  `DatePipe`/`number`/`currency` con locale `it` falliscono a runtime.

## 7. Form e stato

- Reactive Forms per i form complessi; validazioni client allineate al backend.
- Gestione esplicita degli stati loading / errore / vuoto / successo.
- Streaming realtime (copilot, chat, notifiche agenda) via SSE.

## 8. Copilot nel frontend

Il copilot AI è integrato come pannello/chat contestuale: invia il contesto del
paziente/schermata corrente e riceve risposte in streaming. Lato backend usa
Spring AI + tool (vedi [04-AI](04-AI.md)).
