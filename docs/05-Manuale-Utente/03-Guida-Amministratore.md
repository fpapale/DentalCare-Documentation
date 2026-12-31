# Oravelys — Guida per il titolare e l'amministratore

> Versione 31 dicembre 2026. Generato dalle lezioni dell'**Academy**, il manuale ufficiale dentro il programma (`tools/genera_manuale.py`): per correggerlo si corregge la lezione e si rigenera. Le schermate vengono dall'ambiente dimostrativo: nomi e dati dei pazienti sono fittizi.

Il percorso dice cosa fare e in che ordine; le lezioni che richiama seguono, nell'ordine in cui compaiono. Il resto è nel [manuale integrale](MANUALE_UTENTE.md).

## Indice

- [Percorso del titolare](#lezione-percorso-titolare)
- [Clinica e professionisti](#lezione-impostazioni-studio)
- [L'assistente alla poltrona](#lezione-assistente-poltrona)
- [Agenda e visibilità](#lezione-impostazioni-agenda)
- [Verifica in due passaggi](#lezione-verifica-due-passaggi)
- [Prestazioni e listino](#lezione-prestazioni-listino)
- [Preventivi, fatture, visite di controllo e sistema](#lezione-impostazioni-documenti)
- [Copilot e AI](#lezione-impostazioni-ai)
- [Ottimizzazione dell'agenda](#lezione-ottimizzazione-agenda)
- [La dashboard](#lezione-dashboard)
- [Preventivi e avanzamento](#lezione-preventivi)
- [Le visite di controllo](#lezione-richiami)
- [Andamento dello studio](#lezione-andamento-studio)
- [Fatture, acconti e storni](#lezione-fatturazione)
- [Il magazzino](#lezione-magazzino)
- [Accesso d'urgenza](#lezione-accesso-urgenza)
- [Trovare un paziente](#lezione-cercare-paziente)
- [Diagnosi, prescrizioni e documenti](#lezione-diagnosi-prescrizioni-documenti)
- [Cosa fa il Copilot e cosa no](#lezione-copilot-limiti)
- [Ambiente di prova e amministrazione dell'account](#lezione-ambiente-prova-studio)
- [Percorso della segreteria](#lezione-percorso-segreteria)
- [Percorso del medico](#lezione-percorso-medico)
- [Percorso dell'igienista](#lezione-percorso-igienista)

---

<a id="lezione-percorso-titolare"></a>

## 2.4 Percorso del titolare

*Avvio dell'account e delle cliniche, configurazione, controllo dell'andamento, cura dei dati.*

Il percorso di chi è responsabile dello studio: avvio, configurazione, controllo dell'andamento e cura dei dati.

**Per:** titolare e amministratore dello studio. Nell'ambiente di prova scegli **il tuo nome — Amministratore** nel menu in alto.

#### Titolare e professionista

Negli studi veri, al primo accesso, il programma chiede al titolare **Sei anche un professionista?**, con tre risposte: **Dentista**, **Igienista** oppure **No, solo amministratore**. La finestra non si chiude senza scegliere e la risposta si dà una volta sola: decide l'accesso alla cartella clinica.

- **Dentista** o **Igienista**: lavori sui pazienti con quella qualifica, compari in agenda e resti amministratore dell'account. Il menu è quello del tuo ruolo, con in più **Amministrazione**; in **Impostazioni** trovi le schede dell'amministratore e, in più, le tue (*Le mie visite di controllo*, *La mia fatturazione*, *Il mio calendario*). Dopo l'accesso parti dalla dashboard.
- **No, solo amministratore**: gestisci agenda, anagrafica, preventivi, fatture, impostazioni e utenti, ma non apri la cartella clinica: per i dati clinici vali come la segreteria. Il menu ha Dashboard, Agenda, Pazienti, Preventivi, Fatturazione, Visite di controllo, Magazzino, Prestazioni, Impostazioni e Amministrazione, più l'Academy e **Analisi** dove sono attive. Dopo l'accesso parti da **Amministrazione account**.

Finché non hai risposto, la cartella clinica resta chiusa. Nella demo e nell'ambiente di prova la domanda non compare e la persona **Amministratore** resta com'era.

#### 1. Avvio dello studio (una volta)

| Tappa | Cosa fai | Lezione |
|---|---|---|
| Dati dello studio | ragione sociale, partita IVA, SDI, IBAN, intestazione delle fatture | [Clinica e professionisti](#lezione-impostazioni-studio) |
| Professionisti | medici, igienisti, segreteria, con ruolo e dati di fatturazione | [Clinica e professionisti](#lezione-impostazioni-studio) |
| Assistenti | con quali medici e igienisti lavora ognuna: finché non lo indichi, con la visibilità «per medico» non vede nessuna seduta | [L'assistente alla poltrona](#lezione-assistente-poltrona) |
| Agenda | orario di lavoro, giorni, durata dello slot, visibilità dei pazienti | [Agenda e visibilità](#lezione-impostazioni-agenda) |
| Verifica in due passaggi | attiva la tua, poi decidi le regole per il personale | [Verifica in due passaggi](#lezione-verifica-due-passaggi) |
| Listino | prestazioni, prezzi, durate, effetto sul dente | [Prestazioni e listino](#lezione-prestazioni-listino) |
| Documenti | validità dei preventivi, IVA, pagamenti, visite di controllo | [Preventivi, fatture, visite di controllo e sistema](#lezione-impostazioni-documenti) |
| Copilot | modalità (spento, amministrativo, clinico) e istruzioni | [Copilot e AI](#lezione-impostazioni-ai) |
| Ottimizzazione agenda | se la vuoi, la accendi tu, sede per sede, con le regole per categoria | [Ottimizzazione dell'agenda](#lezione-ottimizzazione-agenda) |

#### 2. Il controllo dell'andamento

- Ogni giorno: [La dashboard](#lezione-dashboard) (occupazione, piani da decidere, preventivi inviati).
- Ogni settimana: preventivi **fatturabili** e non ancora fatturati, visite di controllo scadute: [Preventivi e avanzamento](#lezione-preventivi), [Le visite di controllo](#lezione-richiami).
- Ogni mese: fatturato, appuntamenti saltati e confronto fra le sedi, in **Analisi**: [Andamento dello studio](#lezione-andamento-studio).
- Ogni mese: fatture, note di credito, scorte: [Fatture, acconti e storni](#lezione-fatturazione), [Il magazzino](#lezione-magazzino).

#### 3. Cura dei dati e responsabilità

- Chi vede quali pazienti (per medico o condivisi): [Agenda e visibilità](#lezione-impostazioni-agenda).
- **Accessi d'urgenza**: se un dentista apre la cartella di un paziente che non segue, lo leggi nella Dashboard con il motivo: [Accesso d'urgenza](#lezione-accesso-urgenza).
- **Sicurezza**: ogni consultazione dei dati clinici è scritta nel **registro degli accessi**. In **Impostazioni → Sistema → Sicurezza** regoli le soglie degli avvisi, leggi gli avvisi del registro e verifichi l'integrità: [Preventivi, fatture, visite di controllo e sistema](#lezione-impostazioni-documenti).
- **Pazienti cancellati**: in **Pazienti**, solo il titolare vede **Pazienti cancellati** e può ripristinare un paziente eliminato con **Ripristina**: [Trovare un paziente](#lezione-cercare-paziente).
- **Note da firmare** (se sei anche un professionista): l'elenco delle tue bozze. Una bozza lasciata ferma a lungo diventa *abbandonata*, e un altro clinico la può annullare dalla scheda del paziente; il titolare che non è un professionista no, perché non apre la cartella clinica: [Diagnosi, prescrizioni e documenti](#lezione-diagnosi-prescrizioni-documenti).
- Il Copilot clinico e la riservatezza delle conversazioni: [Copilot e AI](#lezione-impostazioni-ai), [Cosa fa il Copilot e cosa no](#lezione-copilot-limiti).
- Ambiente di prova, **cliniche dell'account** (si creano solo dalla pagina del titolare), esportazione dei dati e chiusura dell'account: [Ambiente di prova e amministrazione dell'account](#lezione-ambiente-prova-studio).

#### 4. Conoscere il lavoro degli altri

Il titolare risponde di tutto lo studio: conviene conoscere anche i percorsi di [segreteria](#lezione-percorso-segreteria), [medico](#lezione-percorso-medico) e [igienista](#lezione-percorso-igienista).

#### Prova nel programma

Scegli **Amministratore** nel menu in alto, apri **Impostazioni → Agenda** e controlla orario di lavoro e durata dello slot: tutta l'agenda segue questi due valori.

<a id="lezione-impostazioni-studio"></a>

## 9.1 Clinica e professionisti

*Dati della clinica, modalità di fatturazione, aspetto, professionisti, poltrone e catalogo dell'anamnesi.*

![Un professionista: profilo, ruolo, dati di fatturazione e azioni.](img/academy/32-impostazioni-professionisti.png)

*Un professionista: profilo, ruolo, dati di fatturazione e azioni.*

I dati dello studio e le persone che ci lavorano. Si impostano una volta all'avvio e si aggiornano quando cambia qualcosa.

**Per:** amministratore (menu **Impostazioni**). Nell'ambiente di prova scegli **Amministratore** nel menu in alto.

#### Come sono raccolte le schede

In alto ci sono i gruppi; sotto, le schede del gruppo aperto:

- **Clinica** — dati della clinica, aspetto, poltrone, anamnesi;
- **Professionisti** — elenco, per professionista;
- **Agenda** — orari e slot, visite di controllo, ottimizzazione agenda;
- **Preventivi e fatture** — preventivi, fatturazione;
- **Sistema** — generali, AI, sicurezza;
- **Personali** — le schede di chi lavora anche come professionista. Con una scheda sola il gruppo ne prende il nome (*Le mie tariffe*).

Medici e igienisti vedono solo le loro schede personali.

#### Clinica

Scheda **Dati della clinica** (quella in cui sei entrato): ragione sociale, partita IVA, codice fiscale, indirizzo, telefono, e-mail, sito, **PEC**, **codice SDI** e **IBAN**. Sono i dati che compaiono su preventivi e fatture: vanno compilati prima di emettere il primo documento.

Nella stessa scheda c'è la **modalità di fatturazione**:

- **Clinica (predefinito)** — le fatture sono intestate alla clinica;
- **Medico** — le fatture sono intestate al medico del preventivo (parcella), con i dati di fatturazione del medico e le sue [tariffe](MANUALE_UTENTE.md#lezione-tariffe-medico).

#### Aspetto

In **Clinica → Aspetto** si decide come appare Oravelys a tutti. Lo vede chi amministra: il titolare o un amministratore; nello studio di prova, chi sceglie **Amministratore**. Nell'ambiente di prova del tuo studio l'aspetto è quello dello studio vero: lì la scheda c'è solo per chi lo amministra davvero.

- **Menu** — *Chiaro* o *Scuro*: il colore del menu a sinistra;
- **Tema predefinito** — *Automatico* (chiaro o scuro come il dispositivo), *Chiaro* o *Scuro*;
- **Dashboard** — *Quadrante* (predefinita) o *Classica* ([La dashboard](#lezione-dashboard)).

Con **Salva** le scelte valgono per tutte le sedi e per tutte le persone dell'account. Ognuno può poi cambiare il tema solo per sé, dal proprio nome in alto a destra ([L'interfaccia in un minuto](MANUALE_UTENTE.md#lezione-interfaccia)).

#### Professionisti

**Professionisti → Elenco**: l'elenco delle persone dello studio con il loro ruolo. Selezionandone una:

- **Profilo anagrafico** — nome, cognome, **ruolo** (dentista, igienista, ortodontista, chirurgo, assistente, segreteria, altro), telefono, e-mail, *professionista attivo*. Il ruolo di amministratore e quello di titolare non si assegnano da qui;
- **Con chi lavora** — solo per il ruolo *assistente*: tutti i medici e gli igienisti della sede, oppure solo alcuni. Finché non è indicato, con la visibilità «per medico» l'assistente non vede nessuna seduta e un avviso in cima all'elenco dice chi manca: [L'assistente alla poltrona](#lezione-assistente-poltrona);
- **Dati fatturazione** — partita IVA e dati per le parcelle, se lo studio fattura a nome dei medici;
- **Riassegna pazienti** — passa i pazienti a un altro medico (per esempio quando un collega lascia lo studio);
- **Disattiva** — il professionista non compare più nelle scelte, ma la sua storia resta;
- **Elimina** — solo per chi non ha storia.

**+ Nuovo Professionista** crea una persona; **Pazienti senza medico** elenca i pazienti senza un medico di riferimento, da assegnare.

Le modifiche le fa solo il titolare o un amministratore (nello studio di prova, chi sceglie **Amministratore**). Gli altri vedono l'elenco in sola lettura, senza i dati di fatturazione, e possono cambiare solo la propria foto e i propri dati di fatturazione, sulla propria riga. Nessuno cambia il proprio ruolo né disattiva il proprio account, e solo il titolare cambia l'e-mail di un collega.

#### L'account di un nuovo professionista

Se indichi un'**e-mail**, il programma crea un account e spedisce una **password temporanea**: al primo accesso il professionista ne sceglie una sua ([Accesso e password](MANUALE_UTENTE.md#lezione-accesso-e-password)). Il ruolo decide cosa vede e come risponde il Copilot.

Nello **studio di prova** l'e-mail non si può impostare: i professionisti sono persone fittizie e non devono diventare account veri.

#### Poltrone e anamnesi

Le cliniche dell'account non si creano qui: le crea il titolare dalla sua pagina ([Amministrazione account](#lezione-ambiente-prova-studio)), poi ci entra e completa qui dati, orari, poltrone e il resto.

Nel gruppo **Clinica**:

- **Poltrone** — le poltrone della clinica in cui sei entrato: aggiungile, rinominale (gli appuntamenti seguono il nuovo nome), disattivale quando non si usano più. Si prenota solo sulle poltrone attive; una poltrona con appuntamenti non si elimina, si disattiva. Una clinica nuova parte con *Poltrona 1*. Oltre 8 poltrone attive il programma avvisa prima di aggiungerne: l'agenda giornaliera non le mostra più tutte insieme nemmeno su un monitor grande.
  Ogni poltrona può avere un **luogo** (facoltativo): con l'icona a forma di segnaposto accanto alla poltrona si apre il riquadro *Luogo*, dove indichi nome del luogo, indirizzo, CAP, città, provincia, telefono e note per il paziente (per esempio «citofono 3, secondo piano»). Serve a un ambulatorio distaccato o a chi lavora in più studi. Se è vuoto vale l'indirizzo della sede. Sotto il nome della poltrona compare un riepilogo del luogo; per toglierlo basta svuotare i campi e salvare. Con l'indirizzo serve anche la città, e CAP, città e provincia non si indicano senza l'indirizzo. **Attenzione**: modificare il luogo cambia anche i messaggi degli appuntamenti già fissati su quella poltrona; per un altro studio crea una poltrona nuova e disattiva la vecchia;
- **Anamnesi** — il catalogo delle voci dell'anamnesi, uguale per tutte le sedi: categorie, voci, quali sono **allerta** (le voci della categoria Allergie lo sono sempre).

#### Prova nel programma

Come **Amministratore**, apri **Impostazioni → Professionisti**, seleziona *Gentili Michele* e guarda profilo e dati di fatturazione. Prova **Riassegna pazienti** senza confermare.

#### Codice della segreteria vocale

Giulia, la segreteria vocale, risponde da un **numero unico** per tutti gli studi Oravelys. Chi chiama arriva al vostro studio così:

1. dice nome e cognome: se il numero da cui chiama e il cognome sono di un vostro paziente, Giulia propone il vostro studio e chiede conferma;
2. altrimenti indica il **codice a 5 cifre** dello studio, a voce o con la tastiera del telefono;
3. oppure dice il nome dello studio o del dentista e la città.

Poi Giulia chiede quale prestazione serve e propone gli orari **di chi la può eseguire**, secondo i **Ruoli abilitati** della categoria nel [listino](#lezione-prestazioni-listino). Un dolore o una richiesta che non è nel listino vanno all'odontoiatra; una visita non va mai all'igienista, nemmeno se è in una sua categoria. Se nessuno è libero, Giulia non propone un'altra persona: dice che lo studio può ricontattare il paziente.

Il codice è in **Clinica → Dati della clinica**, riquadro *Codice segreteria vocale*: scrivetelo sui promemoria, sul sito e alla reception. **Genera un nuovo codice** lo sostituisce (dopo una conferma): quello vecchio smette subito di funzionare.

Giulia nomina lo studio solo se numero **e** cognome corrispondono, così chi usa il telefono di un altro non scopre da quale dentista è in cura. Negli studi di prova i pazienti sono fittizi: si arriva allo studio solo con il codice.

**Nello studio di prova** Giulia può fare in tutto un numero limitato di **prenotazioni o spostamenti** (di base 5; le cancellazioni non contano). Il codice dello studio e quante operazioni restano sono nella **Dashboard**, nel riquadro *Prova Giulia al telefono*, e nell'e-mail di benvenuto; Giulia lo ricorda anche all'inizio della chiamata. Finite le operazioni, Giulia può solo cancellare appuntamenti. Generare un nuovo codice non le rimette a disposizione.

<a id="lezione-assistente-poltrona"></a>

## 4.6 L'assistente alla poltrona

*Quali sedute vede, con chi lavora e come farla entrare in una sostituzione.*

L'assistente vede le **sedute in corso** dei medici e degli igienisti con cui lavora: prestazioni previste, allerte ed esami. Non apre la cartella clinica e non legge le note.

**Per:** assistenti alla poltrona, medici, igienisti e titolare.

#### Con chi lavora: lo indica il titolare

In **Impostazioni → Professionisti → Elenco** il titolare o un amministratore seleziona l'assistente e compila **Con chi lavora**:

- **Tutti i medici e gli igienisti della sede**, anche quelli che arriveranno;
- **Solo questi**, scelti dall'elenco.

Nessuna delle due voci è già scelta. Negli studi con la visibilità «per medico», finché nessuno sceglie l'assistente **non vede nessuna seduta**: un avviso in cima all'elenco dice chi manca. Con la visibilità «condivisa» l'assistente vede tutte le sedute in corso e questa scelta non conta ([Agenda e visibilità](#lezione-impostazioni-agenda)).

#### Far entrare un'assistente adesso

Serve per una sostituzione: l'assistente di turno non è fra quelle che lavorano con te. Lo fai tu dalla scheda di seduta, meglio prima di mettere i guanti.

1. Premi **Assistente**, in alto nella scheda di seduta.
2. Scegli **chi**.
3. Scegli **per quanto**: *Solo questa seduta* oppure *Tutte le mie sedute di oggi*.
4. Premi **Fai entrare**.

Puoi prepararlo prima, ma l'assistente vede la seduta solo quando è in corso. L'accesso finisce da solo, e con **Togli** lo chiudi prima. Può farlo il medico o l'igienista dell'appuntamento, oppure il titolare che è anche un clinico; la segreteria no.

L'accesso resta nel registro. Dice che quell'assistente poteva vedere la seduta, **non che ha assistito**.

#### Se sei l'assistente e la seduta non si apre

| Che cosa leggi | Che cosa fare |
|---|---|
| *Non è ancora indicato con chi lavori* | chiedi al titolare di compilare **Con chi lavora**; se devi assistere adesso, chiedi al medico di farti entrare |
| *Questa seduta è di …* | quel medico non è fra quelli con cui lavori: chiedigli di farti entrare |
| *La seduta non è in corso* | se deve ancora cominciare, aspetta che il medico prema **Inizia visita**; se è già chiusa, non si riapre da qui |

Nei primi due casi **fatti dire subito a voce allergie e terapie**, prima di preparare anestesia, farmaci e materiali.

#### Durante la seduta

Puoi importare radiografie, risonanze, ecografie, foto e scansioni e scattare foto. Il dentista o l'igienista ne verifica poi i dati: [Esami e foto durante la visita](MANUALE_UTENTE.md#lezione-esami-in-seduta).

#### Prova nel programma

Come **Amministratore**, apri **Impostazioni → Professionisti → Elenco** e premi **+ Nuovo Professionista**. Scegli il ruolo **Assistente**, guarda il riquadro **Con chi lavora** e chiudi senza salvare.

<a id="lezione-impostazioni-agenda"></a>

## 9.2 Agenda e visibilità

*Slot, orario e giorni di lavoro, chi vede quali pazienti.*

![Durata dello slot, orario e giorni di lavoro, chi vede quali pazienti.](img/academy/31-impostazioni-agenda.png)

*Durata dello slot, orario e giorni di lavoro, chi vede quali pazienti.*

Orario di lavoro, giorni, durata dello slot e visibilità dei pazienti: quattro scelte che cambiano l'agenda e il lavoro di tutti.

**Per:** amministratore (Impostazioni → **Agenda**).

#### Durata dello slot

**15, 20, 30 o 60 minuti.** È il passo della griglia dell'agenda e di tutte le scelte di orario:

- gli orari d'inizio si scelgono solo a passi di slot (con 15 minuti: 08:00, 08:15, 08:30…);
- le durate sono multipli dello slot, e la durata di una prestazione viene arrotondata per eccesso;
- *Proponi orario*, il Copilot e l'assistente telefonica propongono solo orari della griglia;
- un orario fuori griglia (per esempio 14:10) viene rifiutato, con i due slot vicini da proporre.

Uno slot corto dà più flessibilità; uno lungo un'agenda più ordinata. 15 minuti va bene per la maggior parte degli studi.

#### Orario e giorni di lavoro

**Inizio** e **Fine** delimitano la giornata: l'agenda mostra quelle ore e non propone orari fuori. **Giorni lavorativi**: i giorni aperti; gli altri vengono saltati dalle proposte di orario. Sabato e domenica restano comunque non prenotabili.

#### Modalità di gestione pazienti

Chi vede e gestisce quali pazienti, fra i medici della sede:

- **Per medico (predefinito)** — ogni medico e ogni igienista vede e gestisce solo i pazienti che segue: quelli di cui è il riferimento e quelli con cui ha, o ha avuto, un appuntamento;
- **Condivisi** — tutti i medici vedono e gestiscono tutti i pazienti della sede, cartella inclusa.

Con **per medico** il confine è il paziente, e vale ovunque:

| Che cosa | Che cosa cambia per medici e igienisti |
|---|---|
| Cartella e ricerca | solo i pazienti che seguono |
| Prenotazioni | solo i pazienti che seguono, solo nella propria agenda |
| Preventivi | tutti quelli dei pazienti che seguono, anche se li ha scritti un collega |
| Visite di controllo | solo quelle dei pazienti che seguono |
| Copilot | lo stesso confine |
| Assistente alla poltrona | vede le sedute in corso dei soli medici e igienisti con cui lavora: [L'assistente alla poltrona](#lezione-assistente-poltrona) |
| Urgenze | un dentista può aprire la cartella fino a stasera, con un motivo: [Accesso d'urgenza](#lezione-accesso-urgenza) |

Se l'igienista fa le visite di controllo di tutta la sede, con «per medico» vedrà solo quelle dei propri pazienti: le altre le segue la segreteria.

La segreteria vede sempre tutti i pazienti, ma non la cartella clinica. È una scelta che riguarda la riservatezza: va decisa con il responsabile della privacy dello studio.

#### Da sapere

- Cambiare orario o slot non sposta gli appuntamenti già fissati: un vecchio appuntamento fuori griglia resta com'è e si può modificare senza cambiarne l'orario.
- Dopo **Salva** le schermate dell'agenda usano subito i nuovi valori.

#### Prova nel programma

Come **Amministratore**, apri **Impostazioni → Agenda**, porta lo slot a **30 minuti** e salva. Apri **+ Appuntamento** e guarda l'elenco degli orari. Poi riporta lo slot a 15 minuti.

<a id="lezione-verifica-due-passaggi"></a>

## 1.6 Verifica in due passaggi

*La password più un codice sul telefono: attivarla, entrare, codici di recupero, telefono perso e regole dello studio.*

Per entrare servono due cose: la password e un codice sul tuo telefono. Così chi scopre la password non vede le cartelle dei pazienti.

**Per:** tutti; le regole le decide il titolare.

#### Che cosa ti serve

Un'**app dei codici** sul telefono, gratuita: per esempio Google Authenticator o Microsoft Authenticator. Ogni 30 secondi mostra un codice nuovo di 6 cifre. Funziona anche senza rete e non chiede il numero di telefono.

Negli studi veri la verifica è **obbligatoria di partenza**. Dal tuo primo accesso hai **7 giorni** per attivarla (il titolare può cambiarli): finché durano, dopo la password leggi quanti ne restano e puoi scegliere **Più tardi**. Finiti i giorni non si entra senza averla attivata.

#### Attivarla

1. Dopo l'accesso premi **Attiva adesso**. Puoi farlo anche dal menu del tuo nome, in alto a destra, con **Verifica in due passaggi**: per sicurezza si può solo nei primi 10 minuti dopo l'accesso, poi ti chiede di uscire e rientrare.
2. Nell'app dei codici premi **+** e inquadra il disegno (codice QR) che vedi sullo schermo. Se lavori dal telefono premi **Apri nell'app**, oppure copia la chiave e incollala nell'app.
3. Scrivi le **6 cifre** che compaiono nell'app e premi **Continua**.
4. Compaiono **8 codici di recupero**: stampali o scaricali. Servono per entrare se perdi il telefono, ognuno vale una volta sola e **non li vedrai più**. Tienili lontano dal PC dello studio.

Se lavori in due studi diversi la attivi in ognuno: nell'app vedi due righe, con il nome dello studio. Se lavori in più sedi dello stesso studio basta una volta.

#### Entrare ogni giorno

1. Scrivi e-mail e password.
2. Scrivi le 6 cifre che vedi nell'app e premi **Entra**.

Con **Ricorda questo dispositivo** il codice non viene più chiesto su quel computer per un periodo: di partenza 30 giorni per medici e igienisti, 90 per segreteria e assistenti. Vale solo per te: chi usa lo stesso PC scrive il suo codice. Il titolare e gli amministratori lo scrivono a ogni accesso.

Durante la giornata non cambia niente: lo schermo bloccato si riapre con il **PIN**. Dopo 5 tentativi sbagliati si rientra con la password e con il codice.

#### Se qualcosa va storto

- **Non hai il telefono con te.** Premi **Non ho il telefono** e scrivi uno dei codici di recupero. Ti arriva un'e-mail che lo dice.
- **Hai cambiato telefono.** Dal menu del tuo nome apri **Verifica in due passaggi** e premi **Cambia telefono**: serve ancora un codice del telefono vecchio o un codice di recupero. Gli altri dispositivi su cui eri entrato si chiudono.
- **Non hai né il telefono né i codici.** Il titolare azzera la tua verifica e ti dà, di persona o per telefono, un **codice di attivazione** valido 24 ore. Al prossimo accesso lo scrivi e colleghi il telefono nuovo.
- **Sei il titolare e non hai né il telefono né i codici.** Scrivi all'assistenza: ti telefoniamo al numero scritto nel contratto e controlliamo un documento.
- **Il codice è sempre sbagliato.** Controlla che data e ora del telefono siano automatiche. Dopo 5 errori si riparte dalla password; dopo 10 in un quarto d'ora bisogna aspettare 15 minuti. Se sono 10 di seguito ti arriva anche un'e-mail: se non sei stato tu, cambia la password.
- **Ricevi un'e-mail e non sei stato tu.** Cambia subito la password e avvisa il titolare.

#### Password dimenticata

Il codice temporaneo che arriva per e-mail sostituisce solo la password: se hai attivato la verifica servono anche le 6 cifre dell'app. Vedi [Accesso e password](MANUALE_UTENTE.md#lezione-accesso-e-password).

#### Le regole dello studio (titolare)

In **Impostazioni → Sistema → Sicurezza** il titolare sceglie, per tutte le sedi:

- se la verifica è **obbligatoria** o **a scelta di ognuno**, per *Medici e igienisti* e per *Segreteria e assistenti*. Per il titolare e gli amministratori è sempre obbligatoria;
- per quanti giorni si può **ricordare un dispositivo**;
- quanti **giorni** ci sono per attivarla.

Togliere l'obbligo, o allungare i giorni, chiede il codice del titolare e resta scritto nel registro. Chi ha già attivato la verifica la tiene. Sotto le regole vedi **chi l'ha attivata** e a chi restano giorni.

Per un collaboratore rimasto senza telefono apri **Impostazioni → Professionisti**, seleziona la persona e premi **Azzera verifica**. Detta il codice a voce, mai per e-mail: chi le ha rubato la password potrebbe leggere anche quella.

**Cambiare l'e-mail di una persona** (o la tua) chiede il tuo codice, perché da lì passa «Password dimenticata?». Se quella persona aveva attivato la verifica, la riattiva al primo accesso con il nuovo indirizzo; per cambiargliela devi avere attivato la tua.

#### Nello studio di prova

La verifica è facoltativa: nessun invito e nessuna scadenza. Le regole si vedono ma non si cambiano. Nella demo pubblica condivisa non c'è.

#### Prova nel programma

Installa un'app dei codici sul telefono, poi dal menu del tuo nome apri **Verifica in due passaggi** e attivala. Esci e rientra: dopo la password ti chiede le 6 cifre.

<a id="lezione-prestazioni-listino"></a>

## 7.5 Prestazioni e listino

*Prezzi, durate, denti ammessi, effetto sul dente e default per condizione.*

![Il listino, con categorie, prezzi, durate e lo stato che ogni prestazione lascia sul dente.](img/academy/33-prestazioni.png)

*Il listino, con categorie, prezzi, durate e lo stato che ogni prestazione lascia sul dente.*

Il listino è l'elenco delle prestazioni dello studio: nome, prezzo, IVA, durata e regole cliniche. Da lui dipendono piani di cura, preventivi, agenda e odontogramma.

**Per:** amministratore e personale clinico, igienista compreso (menu **Prestazioni**). La segreteria non modifica il listino.

#### Le prestazioni

Le prestazioni sono raggruppate per **categoria** (Conservativa, Endodonzia, Igiene, Implantologia…; le categorie si gestiscono con **Categorie**). Per ognuna:

| Campo | A cosa serve |
|---|---|
| **Prezzo** e **IVA** | il prezzo di listino che arriva nei preventivi |
| **Durata** | propone la durata dell'appuntamento (arrotondata allo slot) |
| **Denti** | su quali denti si può fare (per esempio solo molari, anche decidui, solo denti naturali): il piano di cura offre solo prestazioni ammesse per quel dente |
| **Lascia sul dente** | lo stato del dente dopo l'esecuzione (per esempio *otturazione*): è la proposta che la scheda di seduta fa per l'odontogramma |
| **Attiva** | una prestazione disattivata non compare più nelle scelte, ma resta nei documenti passati |

**+ Nuova Prestazione** ne aggiunge una; la matita modifica, il cestino elimina (solo se non è mai stata usata).

#### Ruoli abilitati delle categorie

Ogni categoria ha i suoi **Ruoli abilitati** (Odontoiatra, Igienista…): solo quei ruoli trovano le sue prestazioni quando ne scelgono una. Senza ruoli selezionati la categoria vale per tutti. Gli elenchi di scelta mostrano le prestazioni che il professionista indicato può eseguire; finché non c'è un professionista, segreteria e amministrazione vedono tutto il listino. I ruoli abilitati li stabiliscono solo il **titolare** e l'**amministratore**: gli altri li vedono in sola lettura, così nessuno si abilita da sé le prestazioni di un altro ruolo.

Gli stessi ruoli decidono a chi **Giulia**, la segreteria vocale, assegna un appuntamento preso al telefono: prima lo specialista della categoria, poi l'odontoiatra se è abilitato. Per dare l'igiene **solo** all'igienista, nella categoria *Igiene* lasciate selezionato soltanto **Igienista**.

I ruoli decidono anche **chi può eseguire** la prestazione: il programma rifiuta un professionista non abilitato in una voce del piano di cura, in un appuntamento nato dal piano e in una seduta. Anche **spostare una prestazione in un'altra categoria** e **creare una categoria** spettano al titolare e all'amministratore; le altre modifiche al listino restano ai ruoli clinici.

#### Default per condizione

In fondo alla pagina, **Default per condizione** dice al programma quale prestazione proporre per ogni condizione dell'odontogramma, per esempio *carie su una superficie → otturazione monofacciale*, *carie su due superfici → bifacciale*. È la tabella che usa [Genera piano di cura](MANUALE_UTENTE.md#lezione-genera-piano). **Ordine** decide quale proposta compare per prima quando ce n'è più d'una. La *Lesione periapicale* non si collega a nessuna prestazione: è un reperto da valutare.

#### Da sapere

- Cambiare un prezzo vale per i **nuovi** preventivi: quelli già fatti mantengono il prezzo con cui sono nati.
- Un medico può avere **prezzi suoi** diversi dal listino: [Le tariffe del medico](MANUALE_UTENTE.md#lezione-tariffe-medico).
- La configurazione di *Lascia sul dente* è clinica: la modificano solo i ruoli clinici e l'amministratore.

#### Prova nel programma

Apri **Prestazioni**, trova *Otturazione composito monofacciale* e guarda cosa lascia sul dente. Poi scorri fino a **Default per condizione**.

<a id="lezione-impostazioni-documenti"></a>

## 9.4 Preventivi, fatture, visite di controllo e sistema

*Valori predefiniti dei documenti, intervalli delle visite di controllo, preferenze, spazio dei file, scheda Sicurezza.*

Le impostazioni che decidono come nascono preventivi, fatture e visite di controllo, e alcune preferenze dell'applicazione. Preventivi, fatturazione e visite di controllo valgono per **tutta la sede**: le salva il server e le applica a chiunque lavori nella sede, da qualunque computer.

**Per:** titolare e amministratore (menu **Impostazioni**).

#### Preventivi

- **Validità Preventivo** — per quanti giorni vale un nuovo preventivo; la data si può cambiare su ciascuno. Oltre la data il preventivo diventa *Scaduto*.
- **Prefisso Numero Preventivo** — la parte fissa della numerazione dei nuovi preventivi (lettere e cifre, massimo 8). Vuoto: le prime lettere della città della sede.
- **Aliquota IVA Predefinita** — 0%, 4%, 5%, 10% o 22%: quella proposta quando crei una nuova prestazione nel listino. Le voci del preventivo usano l'IVA della loro prestazione, se non ne scrivi una diversa (le prestazioni sanitarie sono di norma esenti). Cambiare l'aliquota non tocca le prestazioni già in listino: per portarla su tutte premi **Applica al listino**, che salva e ti chiede conferma. I preventivi e le fatture già fatti non cambiano.

#### Fatturazione

- **Metodo di Pagamento Predefinito** — contanti, bonifico, carta di credito, assegno, RID/SDD: quello delle nuove fatture.
- **Scadenza Predefinita Fattura** — quanti giorni dopo la creazione scade il pagamento, quando la fattura nuova non ha una scadenza.
- **Prefisso Fatture Studio** — la parte fissa del numero delle fatture intestate allo studio (per esempio FATT-2026-00001). Cambiarlo non fa ripartire il numero progressivo dell'anno.

A chi è intestata la fattura (studio o medico) si sceglie in Clinica → Dati della clinica: [Clinica e professionisti](#lezione-impostazioni-studio).

#### Visite di controllo

- **Intervallo visita di controllo** — 3, 6, 9 o 12 mesi dall'ultima visita;
- **Intervallo secondo richiamo** — mesi dall'ultima visita oltre i quali una visita di controllo ancora aperta diventa *Secondo richiamo*, a priorità alta;
- **Template del promemoria della visita di controllo** — il testo del messaggio al paziente, con {paziente}, {studio} e {telefono} al posto di nome del paziente, nome e telefono della sede. Lo trovi in **Registra contatto**, da copiare o da inviare per e-mail o WhatsApp.

Sono i valori che usa **Genera visite di controllo**: [Le visite di controllo](#lezione-richiami). Un medico o un igienista può impostare intervalli e testo propri (**Impostazioni → Le mie visite di controllo**): valgono per i pazienti la cui ultima visita è stata con lui.

Allo stesso modo, nella fatturazione a nome dei medici, ciascuno può avere metodo di pagamento, scadenza, prefisso e IBAN propri (**Impostazioni → La mia fatturazione**). L'amministratore li vede e li cambia in **Impostazioni → Professionisti → Per professionista**.

#### Sistema

- **WhatsApp** — impostazione generale della sede, la cambia l'amministratore:
  - **WhatsApp attivo**: spento, i pulsanti WhatsApp spariscono da visite di controllo, appuntamenti e «Avvisa il paziente»; restano e-mail e «non serve».
  - **Numero WhatsApp Business dello studio**: quello del titolare. I messaggi si aprono su questo account (telefono o WhatsApp Web) con il testo pronto, la segreteria preme invio, e lì arrivano le risposte dei pazienti.
  - **Modalità**: oggi **Manuale** (gratis, lo invia una persona). **Automatico** arriverà più avanti: i messaggi partiranno da soli e le risposte andranno alla segreteria e al medico che segue il paziente, con un costo a messaggio fissato da Meta.

- **Errori intelligenti** — quando un'operazione fallisce, il messaggio tecnico viene riscritto in linguaggio semplice dall'AI. Spento, compare il messaggio originale e non viene inviato nulla.
- **Righe appuntamenti in Dashboard** — quante righe mostrare per pagina.
- **Note delle allergie nella scheda paziente** — oltre quanti caratteri si accorcia la nota di un'allergia nell'intestazione del paziente: 20, 40, 60 o 80, oppure un numero da 10 a 200 (predefinito 40; un valore fuori da questi limiti vale come il predefinito). Il nome dell'allergia non si accorcia mai e la nota intera si legge col mouse o col tocco. Vale sul dispositivo su cui la salvi.
- **Versione applicazione** — utile quando si scrive all'assistenza.

#### File e spazio

La scheda **Sistema → File e spazio** compare solo al titolare:

- **Spazio usato**, diviso fra radiografie, modelli 3D e foto. Quando è quasi finito compare un avviso anche nella Dashboard; quando finisce, i file nuovi vengono rifiutati;
- **Dimensione massima di un file**: per CBCT e archivi ZIP, per i modelli 3D, per foto, PDF e altre radiografie. Accanto a ogni campo leggi il massimo ammesso;
- **Caricamento non finito: si può riprendere entro** — dopo quanti giorni si cancella la parte già arrivata;
- **Protezione dei file**: i file sono conservati cifrati. I file caricati prima di questa funzione vengono cifrati di notte, e qui leggi quanti ne mancano.

#### Sicurezza

La scheda **Sicurezza** compare solo al titolare. In cima c'è la **Verifica in due passaggi**: chi la deve usare, per quanto si ricorda un dispositivo e chi l'ha già attivata, per tutte le sedi ([lezione](#lezione-verifica-due-passaggi)).

Ogni volta che qualcuno apre o modifica dati clinici, il programma lo scrive nel **registro degli accessi**: non si cancella e non si modifica. Qui lo tieni d'occhio:

- **Soglie degli avvisi** — il registro segnala i comportamenti anomali. Le soglie valgono per la sede e ogni modifica viene a sua volta registrata. Sono tre voci:
  - **Pazienti aperti (5-500)** in una **Finestra in minuti (1-240)**;
  - **Accessi negati all'ora (1-200)**;
  - due caselle: *Segnala le consultazioni fuori dall'orario della sede* e il riepilogo e-mail giornaliero degli avvisi non visti;
- **Avvisi del registro** — l'elenco degli avvisi, con **Solo da vedere**, **Segna come visto** e **Mostra pazienti** (l'apertura dell'elenco è registrata, e il programma chiede conferma). Gli avvisi d'integrità non si cancellano: un registro alterato resta segnalato per sempre;
- **Integrità del registro** — **Verifica integrità del registro** controlla che nessun evento sia stato alterato. Anche la verifica viene registrata.

#### Pazienti cancellati

Un paziente eliminato non scompare dal database: il titolare lo ritrova in **Pazienti → Pazienti cancellati** e lo riporta negli elenchi con **Ripristina**. Vedi [Trovare un paziente](#lezione-cercare-paziente).

#### Da sapere

Ogni scheda ha il suo **Salva**: salva prima di uscire dalle Impostazioni. Valori fuori misura (per esempio un prefisso con trattini o una validità di 0 giorni) vengono rifiutati con un messaggio accanto al pulsante.

#### Prova nel programma

Come **Amministratore**, apri **Impostazioni → Agenda → Visite di controllo** e guarda gli intervalli. Poi apri **Visite di controllo** dal menu e prova **Genera visite di controllo**.

<a id="lezione-impostazioni-ai"></a>

## 9.5 Copilot e AI

*Modo del Copilot (spento, amministrativo, clinico) e istruzioni.*

Come si comporta il Copilot nello studio: se risponde, a chi, e con quali istruzioni.

**Per:** titolare dello studio (Impostazioni → **Sistema → AI**). Nello studio di prova: **Amministratore**.

#### Modo del Copilot

Una scelta per tutto lo studio:

| Modo | Cosa succede |
|---|---|
| **Spento** | il Copilot non risponde a nessuno, in nessuna sede |
| **Amministrativo** | agenda, pazienti senza dati sanitari, preventivi, visite di controllo, fatture, magazzino |
| **Clinico** | in più odontogramma, anamnesi, diagnosi e prescrizioni, **solo per i medici** |

Il modo clinico tratta dati sanitari: prima di attivarlo serve la **valutazione d'impatto privacy (DPIA)** aggiornata dello studio. Igienisti e segreteria restano comunque in modalità amministrativa. Ogni cambio di modo viene registrato, con nome e data.

#### Le istruzioni del Copilot

Nella stessa scheda, **Prompt Assistente AI** mostra i testi con cui il Copilot viene istruito (per esempio il tono, le regole di prudenza), per ogni lingua:

- **Salva** — lo studio usa la sua versione, segnata *Personalizzato per lo studio*;
- **Ripristina predefinito** — torna al testo di fabbrica.

Modificarli cambia il comportamento del Copilot per tutti: farlo con prudenza, e provare dopo ogni modifica. Alcune regole non dipendono da questi testi e restano sempre valide (per esempio: in modalità amministrativa niente indicazioni cliniche).

#### Da sapere

- Le domande al Copilot passano da un filtro che sostituisce nomi e dati identificativi con pseudonimi prima di raggiungere il servizio di intelligenza artificiale esterno: [Cosa fa il Copilot e cosa no](#lezione-copilot-limiti).
- Gli **errori intelligenti** si accendono a parte, in Impostazioni → Sistema.

#### Prova nel programma

Come **Amministratore**, apri **Impostazioni → Sistema → AI**, passa a **Amministrativo** e salva. Torna al tuo nome, apri il Copilot e leggi il messaggio di apertura. Poi rimetti **Clinico**.

<a id="lezione-ottimizzazione-agenda"></a>

## 4.7 Ottimizzazione dell'agenda

*Proposte per riempire i posti liberati: chi le accende, come si confermano nel Copilot e cosa non fanno.*

![Le impostazioni dell'ottimizzazione e, a destra, la guida «Come funziona l'ottimizzazione».](img/academy/37-impostazioni-ottimizzazione-agenda.png)

*Le impostazioni dell'ottimizzazione e, a destra, la guida «Come funziona l'ottimizzazione».*

Quando un appuntamento si annulla o si sposta, il posto in agenda resta vuoto. L'ottimizzazione dell'agenda propone come riempirlo; la decisione resta sempre a una persona.

**Per:** titolare, segreteria, odontoiatri e igienisti.

#### Cos'è e quando parte

Dopo un annullamento o uno spostamento, Oravelys manda a un servizio di ottimizzazione una fotografia **pseudonimizzata** dell'agenda della sede (codici al posto dei nomi) e riceve delle **proposte** per il posto liberato:

- **spostare un appuntamento** già fissato, per anticiparlo nel posto libero;
- **prenotare la prossima voce di un piano di cura** accettato;
- **prenotare una visita di controllo** ancora da contattare: si propongono solo quelle automatiche (controllo periodico e secondo richiamo).

Una proposta può avere più passi: per esempio spostare un paziente nel posto libero e poi riempire il posto che lascia. I passi si fanno nell'ordine, uno alla volta.

*Esempio:* martedì alle 10:00 un paziente annulla la sua seduta di igiene di 45 minuti con l'igienista. Il Copilot può proporre di anticipare a martedì alle 10:00 la seduta di igiene di un altro paziente con la stessa igienista, fissata fra tre settimane, oppure di prenotare nel posto libero la seduta di igiene prevista dal piano di cura di un altro paziente. Se invece si libera un posto dell'odontoiatra, può proporre anche una visita di controllo da contattare.

Le proposte non si applicano mai da sole: le vedi nel Copilot, ne apri l'anteprima e confermi con il codice di 4 cifre, dopo che il paziente ha accettato (per un minore, il genitore o il tutore).

#### Chi la accende

La accende il **titolare**, da **Impostazioni → Agenda → Ottimizzazione agenda**. Le scelte cliniche le fa l'odontoiatra responsabile della sede (direttore sanitario): le regole per categoria, i giorni di blocco post-operatorio e i ruoli idonei per le visite di controllo. Il direttore sanitario controlla anche quali voci del catalogo anamnesi valgono «severa». L'ottimizzazione si accende dopo queste scelte. L'ottimizzazione parte **spenta**, **per sede**: ogni sede del tenant ha le sue impostazioni e va accesa una per una. Nessuna regola per categoria parte spuntata, e nemmeno lo spostamento degli appuntamenti; partono spuntate le due caselle di «Cosa può essere proposto per riempire un posto» e il ruolo idoneo Odontoiatra. Nello studio di prova: scegli **Amministratore** nel menu in alto. Nello studio di prova e nell'ambiente di prova l'ottimizzazione è già **accesa**, con regole preimpostate per l'esempio (vedi *Prova tu*).

Accanto alle impostazioni, nel pannello destro, una guida spiega ogni impostazione con un esempio. Su uno schermo stretto, o con il pannello laterale nascosto, la stessa guida è nel riquadro **Come funziona l'ottimizzazione**, in cima alla scheda.

| Impostazione | Cosa decide |
|---|---|
| Ottimizzazione attiva per questa sede | senza questa casella non parte nessun calcolo |
| Regole generali | orizzonte di ricerca, finestra per anticipare appuntamenti, preavviso minimo per spostare un appuntamento, anticipo minimo per riempire un posto, spostamenti massimi per paziente e periodo di conteggio, rinvio massimo, azioni massime per proposta, proposte massime mostrate, età massima dei piani di cura, durata, anticipo massimo ed esclusione delle visite di controllo, giorni di blocco post-operatorio |
| Consenti di proporre lo spostamento di appuntamenti già fissati | parte spenta: senza, le proposte riempiono il posto solo con nuove prenotazioni |
| Cosa può essere proposto per riempire un posto | voci dei piani di cura accettati; visite di controllo da contattare (le regole per categoria non le riguardano, salvo il blocco post-operatorio). Partono spuntate tutte e due; almeno una resta spuntata |
| Visite di controllo | la voce di listino da usare e i ruoli idonei |
| Regole per categoria del listino | per ogni categoria di prestazione: **si può spostare**, **si può proporre per riempire un posto**, **si può proporre anche a pazienti con anamnesi severa** (solo per le sedute dei piani di cura), **dopo questa prestazione eseguita gli appuntamenti del paziente non si spostano** (blocco post-operatorio, per i giorni impostati) |

Accanto a ogni regola per categoria compare, quando c'è, un **valore consigliato**: è un suggerimento prudenziale di Oravelys, non una linea guida né una norma. Le caselle non sono mai pre-spuntate: decide il direttore sanitario, categoria per categoria. Anche i valori di partenza, come i 21 giorni di blocco post-operatorio, non sono indicazioni cliniche. I giorni di blocco sono un valore solo, uguale per tutte le categorie con la casella accesa.

Una categoria non spostabile, o un appuntamento senza prestazione, resta fermo. Una categoria senza nessuna casella spuntata resta ferma, ma non è sempre la scelta più prudente: senza la casella del blocco post-operatorio, dopo un intervento di quella categoria il blocco non parte. Restano fermi anche gli appuntamenti dei pazienti con anamnesi severa e quelli dei pazienti nel blocco post-operatorio, che non vengono nemmeno proposti per riempire posti.

Il blocco post-operatorio riguarda solo le proposte: il paziente si prenota a mano come sempre, compresi i controlli dopo l'intervento. Parte quando la voce del piano dell'intervento è segnata come eseguita, e i giorni si contano dalla data di esecuzione registrata sulla voce. Per un intervento fuori dal piano il blocco non parte: il medico mette «Non spostare» sugli appuntamenti successivi del paziente (controlli, rimozione dei punti). «Non spostare» però non impedisce che il paziente venga proposto per una visita di controllo o per la seduta di un piano.

Le impostazioni avanzate (i pesi) hanno un valore predefinito: se non c'è un motivo, lasciale vuote.

#### Le visite di controllo

Le regole per categoria del listino **non valgono per le visite di controllo da contattare**, tranne il blocco post-operatorio: un paziente nel blocco non viene proposto nemmeno per una visita di controllo. Per il resto contano solo le impostazioni delle visite di controllo (voce di listino, ruoli idonei, durata, anticipo massimo, esclusione di chi ha già un appuntamento).

- **Ruoli idonei** (di partenza: Odontoiatra): chi può fare la visita di controllo proposta. È una scelta clinica del direttore sanitario. La visita di controllo è un atto dell'odontoiatra: aggiungere «Igienista» ha senso solo se nella sede il controllo periodico si fa durante la seduta di igiene, con il passaggio dell'odontoiatra. Il programma non controlla che in quel momento un odontoiatra sia in sede: se la visita di controllo è proposta con l'igienista, chi conferma controlla che in quell'orario ci sia un odontoiatra.
- Se il professionista abituale del paziente ha un ruolo idoneo, si preferisce lui.
- Un paziente con anamnesi severa **può essere proposto per una visita di controllo**: Oravelys chiede di metterlo solo a fine giornata, e l'anteprima non segnala l'anamnesi. La casella «Visite di controllo da contattare» parte spuntata: prima di accendere l'ottimizzazione, fai decidere al direttore sanitario se lasciarla. Prima di confermare, il medico controlli l'anamnesi del paziente.

#### Pazienti con anamnesi severa

Per l'ottimizzazione un paziente ha l'**anamnesi severa** quando almeno una voce della sua anamnesi ha gravità «severa» nel catalogo anamnesi. Quali voci contano lo decide il catalogo: controllalo con il direttore sanitario. Un paziente **senza anamnesi compilata** risulta non severo.

- I suoi appuntamenti già fissati non si spostano mai.
- Per le sedute dei piani di cura viene proposto solo nelle categorie con «Si può proporre anche a pazienti con anamnesi severa».
- Per le visite di controllo da contattare può essere proposto, qualunque cosa dica la casella «Si può proporre anche a pazienti con anamnesi severa».
- Quando viene proposto, Oravelys chiede di metterlo solo a fine giornata. È una regola del programma, non un'indicazione clinica.
- L'anticipo minimo per riempire un posto (2 ore di partenza) vale anche per lui, e l'anteprima non dice che l'anamnesi è severa. Prima di confermare, il medico controlli l'anamnesi e le eventuali preparazioni, per esempio una profilassi antibiotica.

#### La casella «Non spostare»

Nella [scheda paziente](MANUALE_UTENTE.md#lezione-scheda-paziente), sugli appuntamenti, la casella **Non spostare (ottimizzazione dell'agenda)** esclude quell'appuntamento da ogni proposta.

- La mette **solo il medico** (odontoiatra, ortodontista, chirurgo orale): per gli altri ruoli la casella è visibile ma in sola lettura.
- Si può mettere solo su appuntamenti **futuri**, **prenotati o confermati**.
- Vale subito: una proposta già calcolata che riguardava quell'appuntamento non si applica più e al primo ricontrollo diventa superata.
- Sotto la casella compare chi l'ha messa e quando.
- Un medico con la visibilità «per medico» la può mettere solo sugli appuntamenti della propria agenda.

#### Chi vede le proposte

Le proposte sono nel **Copilot**, per chiunque amministri gli appuntamenti: **segreteria, titolare, medici e igienisti**. Non servono il Copilot clinico né un ruolo particolare: è lo stesso Copilot amministrativo che sposta gli appuntamenti.

Con la visibilità **per medico** ([Agenda e visibilità](#lezione-impostazioni-agenda)) ogni medico vede e applica solo le proposte della **propria agenda**. Se chiede quelle di un collega, il Copilot rifiuta e non mostra niente. Segreteria e titolare vedono tutte le proposte della sede.

Se l'ottimizzazione è spenta per la sede, il Copilot lo dice e non mostra proposte.

#### Come si usa nel Copilot

1. Chiedi: *«mostrami le proposte dell'agenda»*. Puoi limitare a un giorno (*«le proposte di giovedì»*) o a un medico. Ogni proposta ha un codice come **P-123**, il motivo, i numeri (minuti riempiti, valore, spostamenti) e i **passi** in ordine: chi chiamare, cosa prenotare o spostare, da quando a quando, con chi e in quale poltrona.
2. Se il passo prenota una visita di controllo o la seduta di un piano, prima di telefonare fai controllare l'anamnesi del paziente al medico: l'anteprima non dice se è severa. Telefona al paziente. Poi chiedi l'anteprima: *«prepara il passo 1 della proposta P-123»*. Il Copilot mostra paziente, appuntamento, orario di partenza e di arrivo, medico, poltrona e motivo, e un **codice di conferma di 4 cifre**. Finora non è stato salvato niente.
3. Se il paziente accetta, scrivi il codice: *«conferma 1234»*. L'appuntamento viene spostato o prenotato con tutti i controlli di sempre ([I vincoli dell'agenda](MANUALE_UTENTE.md#lezione-vincoli-agenda)).
4. Se il paziente **rifiuta** o **non risponde**, dillo: *«il paziente della P-123 passo 1 ha rifiutato»* oppure *«non risponde»*. Il Copilot prepara l'anteprima dell'esito e anche questo si conferma con il codice. **Rifiutata** chiude la proposta; **non risponde** chiude il passo e la proposta resta com'è. Nessun appuntamento cambia.

I passi vanno fatti nell'ordine: il secondo non si prepara prima del primo.

Se una proposta rinvia un appuntamento e al telefono il paziente riferisce dolore o gonfiore, non confermare il rinvio e avvisa il medico: il programma non sa se il paziente ha dolore.

#### Se nel frattempo qualcosa cambia

Tra il calcolo della proposta e la tua conferma l'agenda può cambiare: il posto viene occupato, l'appuntamento da spostare è modificato o annullato, qualcuno mette «Non spostare», le regole della sede cambiano, l'orario proposto passa. Oravelys **ricontrolla tutto** a ogni anteprima e alla conferma. Se qualcosa non torna, la proposta diventa **superata** (o scaduta), il Copilot dice il motivo in una frase e **nessuna modifica viene salvata**. Chiedi di nuovo le proposte: quelle valide sono quelle aperte.

Se annulli un appuntamento prenotato da una proposta per una visita di controllo, la visita di controllo resta «Confermata» e l'ottimizzatore non la ripropone: rimettila «Da contattare» dall'elenco delle visite di controllo e contatta tu il paziente.

#### Cosa non fa

- **Non sposta niente da sola**: ogni passo passa da anteprima e codice di conferma.
- **Non decide al posto del medico**: le categorie non spostabili, il blocco dopo un intervento e «Non spostare» sono regole che stabilisce chi ne ha la responsabilità, e restano valide anche se la proposta le contraddirebbe.
- **Non cambia mai il professionista**: lo spostamento resta con lo stesso medico o igienista.
- **Non anticipa una voce del piano prima della sua data prevista**; una voce senza data prevista si può proporre da subito. La prossima voce è la prima non ancora eseguita, nell'ordine di priorità del piano: il medico tenga in ordine le priorità. Se una fase non va anticipata (rimozione dei punti, rivalutazione dopo la terapia parodontale, fasi su impianti, sedute che aspettano il laboratorio), il medico mette la data prevista nella voce, oppure il direttore sanitario lascia ferma la categoria.
- **Non legge diagnosi, note, sintomi né i lavori del laboratorio**: conosce solo le impostazioni, l'anamnesi severa, il blocco post-operatorio e «Non spostare». Una seduta già fissata che per un motivo clinico non va anticipata né rinviata (un paziente con dolore, una medicazione intermedia, un lavoro del laboratorio non ancora pronto) il medico la tiene ferma con «Non spostare». Per una seduta del piano non ancora prenotata «Non spostare» non si può usare: il medico mette la data prevista nella voce del piano. Se non sei il medico e pensi che serva, avvisalo.
- **Non manda nomi all'ottimizzatore**: il servizio riceve solo codici, ruoli, orari, durate, valori e i vincoli d'orario dei pazienti, mai nomi, note, denti o diagnosi. I nomi dei pazienti li vedi tu in Oravelys, mai fuori.
- **Non è necessaria**: con l'ottimizzazione spenta o non raggiungibile l'agenda funziona come sempre.

Per ora chi ha già rifiutato non viene escluso in automatico: prima di chiamare, controlla se il paziente ha già detto di no.

#### Prova nel programma

Nello **studio di prova**, e nell'ambiente di prova del tuo studio, l'ottimizzazione è già accesa e c'è un esempio pronto con pazienti inventati. Le regole per categoria sono preimpostate **solo per la prova**: in uno studio vero partono spente e le decide il direttore sanitario.

1. Apri la scheda di **Lorenzo Pace** (*Prova ora*) e annulla il suo primo appuntamento futuro: è nella tua agenda. Se Lorenzo Pace non c'è, la prova è stata creata prima di questo esempio: usa **Ripristina i dati di esempio**.
2. Aspetta un minuto, poi chiedi al Copilot: *«mostrami le proposte dell'agenda»*. Per il posto liberato compaiono fino a cinque proposte, scelte dal servizio di ottimizzazione fra i candidati dell'esempio: anticipare l'otturazione di **Giorgia Valli**, prenotare la prossima seduta del piano di cura di **Federico Sala**, prenotare la visita di controllo di **Anna Testa**.
3. Scegline una: *«prepara il passo 1 della proposta P-…»*. In agenda non è ancora cambiato niente; scrivi *«conferma»* con il codice di 4 cifre e solo allora l'appuntamento viene spostato o prenotato.
4. Scegli la persona **Amministratore** e apri **Impostazioni → Agenda → Ottimizzazione agenda**: guarda le regole per categoria e i valori consigliati. Tre pazienti con la stessa otturazione di Giorgia Valli non vengono mai proposti, ognuno per un motivo: **Davide Orsini** ha «Non spostare», **Teresa Galli** ha un'anamnesi severa, **Pietro Riva** è stato operato da poco ed è nel blocco post-operatorio.

Da sapere, nella prova:

- l'ottimizzazione non legge le note degli appuntamenti: decidono le caselle e le regole;
- «fine giornata» per i pazienti con anamnesi severa è una regola del programma, non un'indicazione clinica;
- il blocco post-operatorio parte solo quando l'intervento è segnato come eseguito nel piano di cura;
- i tempi preimpostati (48 ore di preavviso, 2 ore di anticipo, 28 giorni di orizzonte, 21 giorni di blocco post-operatorio) sono valori prudenziali del programma, non linee guida cliniche;
- per rifare la prova, o se sono passati più di 10 giorni, usa **Ripristina i dati di esempio**: le date ripartono da oggi;
- non inserire dati di pazienti veri.

Nel tuo studio vero, da titolare: apri **Impostazioni → Agenda → Ottimizzazione agenda**, leggi la guida a lato, guarda i valori consigliati e fai scegliere al direttore sanitario quali caselle spuntare.

<a id="lezione-dashboard"></a>

## 1.3 La dashboard

*Indicatori, prossimi appuntamenti, allerte e scadenze.*

![La dashboard «Quadrante»: la giornata come un orologio, accanto gli indicatori e la legenda, a destra chi è in poltrona e cosa resta da fare.](img/academy/02-segreteria-dashboard.png)

*La dashboard «Quadrante»: la giornata come un orologio, accanto gli indicatori e la legenda, a destra chi è in poltrona e cosa resta da fare.*

La dashboard è la prima schermata dopo l'accesso: in un colpo d'occhio dice com'è la giornata e cosa aspetta una decisione.

**Per:** tutti. Il medico vede i propri appuntamenti, la segreteria e l'amministratore l'intero studio.

Le dashboard sono due, con le stesse informazioni e le stesse funzioni: **Quadrante**, quella predefinita, e **Classica**. La scelta la fa il titolare o un amministratore in **Impostazioni → Clinica → Aspetto** e vale per tutte le persone dell'account.

#### Il quadrante

La giornata è disegnata come un orologio: le 12 in alto, le 15 a destra, le 18 in basso. Ogni **anello** è una poltrona, ogni **spicchio** un appuntamento; la lancetta segna l'ora e il titolo riassume le visite chiuse, quelle in poltrona e quelle da accogliere. Il colore dice lo stato, spiegato nella legenda: *Chiusa*, *In poltrona*, *Presente*, *Confermata*, *Da confermare*, *Posto libero*. Quando servono compaiono anche *Non presentato* e *Senza esito*: un appuntamento già passato di cui nessuno ha scritto com'è andata.

Il cerchio con il **punto esclamativo** segnala un'**allerta clinica** sulle visite non ancora chiuse. È uguale per tutti e non dice di quale allerta si tratta: per saperlo il clinico apre il dettaglio. Se il segno non c'è vuol dire solo che non risulta nessuna allerta registrata, non che il paziente non abbia rischi: l'anamnesi va comunque verificata.

Un **posto libero** è l'orario lasciato da un appuntamento annullato, quando la poltrona è ancora libera e il professionista è in sede e senza altri impegni: **Riempi** apre un nuovo appuntamento già compilato con quell'orario.

Cliccando uno spicchio si apre la scheda dell'appuntamento, con il collegamento alla scheda del paziente. Il pulsante **Elenco** mostra gli stessi appuntamenti in righe, con i filtri per stato; su telefono si parte da lì.

Sul computer il quadrante sta in **una sola schermata**: accanto all'orologio ci sono gli indicatori e la legenda, a destra il pannello. Se le cose da fare sono tante, scorre solo il pannello.

Il pannello a destra ha queste parti:

- **Prova Giulia al telefono**: solo negli studi di prova, in cima, con il numero, il codice da usare e quante operazioni restano.
- **In poltrona adesso**: chi è in cura in questo momento, con chi e fino a che ora.
- **Da fare**: i pazienti *da avvisare*, gli appuntamenti di oggi *senza esito*, i posti liberi, gli appuntamenti ancora da confermare e, per i clinici, *Note da firmare*, *Atti da confermare*, *Atti restituiti* e *Documenti da verificare*. Il titolare vede anche un avviso quando lo spazio dei file è quasi finito.
- **Preventivi**: quanti aspettano una risposta e quanti sono fermi da troppi giorni. Quando tutto sta in una schermata li trovi fra gli indicatori.

Se lo schermo è stretto, o se hai nascosto il pannello con il suo pulsante, le stesse parti stanno sotto il quadrante e in alto compare **Da fare**, con il numero delle cose che aspettano: un clic ti ci porta. Sugli schermi piccoli, o molto bassi, la pagina scorre e gli indicatori sono in fondo.

Le parti che seguono valgono per tutte e due le dashboard: cambia solo dove si trovano nella pagina.

#### Gli indicatori

- **Pazienti** e **Oggi**: quanti pazienti segue lo studio e quanti appuntamenti ci sono oggi.
- **Preventivi inviati**: offerte consegnate e in attesa di risposta. Nel quadrante in una schermata, sotto il numero leggi quanti sono fermi da troppi giorni: un clic apre l'elenco di quelli in attesa.
- **Piani attivi**, divisi in *Bozza*, *Da decidere*, *Accettati*, *Rifiutati*. Molti piani *da decidere* sono lavoro che aspetta il paziente.
- **Occupazione oggi**: quanto sono piene le poltrone, con previsti, completati e annullati.

#### Da avvisare

Compare solo quando c'è qualcosa da fare: i pazienti a cui va comunicata una **prenotazione**, uno **spostamento** o una **cancellazione** e che nessuno ha ancora avvisato. Ci finiscono le operazioni fatte da **Giulia** al telefono (l'e-mail l'ha già mandata lei: resta da decidere WhatsApp) e quelle per cui qualcuno ha scelto «Più tardi». **Avvisa** apre la finestra [Avvisa il paziente](MANUALE_UTENTE.md#lezione-gestire-appuntamenti); se gli avvisi sono più d'uno, **Avvisa uno dopo l'altro** li propone in fila.

#### Accessi d'urgenza

Compare quando un dentista ha aperto in urgenza la cartella di un paziente che non segue. Titolare e medico di riferimento leggono chi, quando e perché; la segreteria legge solo che c'è una visita *da regolarizzare*, con **Registra l'appuntamento**. L'avviso resta finché non premi **Ho visto**: [Accesso d'urgenza](#lezione-accesso-urgenza).

#### Prestazioni corrette

Compare in due casi, e resta finché non premi **Ho visto**:

- un collega ha corretto una **tua** prestazione segnata «Eseguita» per errore: leggi paziente, prestazione, chi l'ha corretta e il motivo;
- hai corretto tu una prestazione fatta in realtà su un altro dente, o al posto di un'altra: è il promemoria per registrare quella giusta.

Come si corregge: [Seduta dimenticata o già chiusa](MANUALE_UTENTE.md#lezione-seduta-dimenticata).

#### Note da firmare, Da confermare, Restituite, Documenti da verificare

Nel quadrante sono righe di *Da fare* e si chiamano *Note da firmare*, *Atti da confermare*, *Atti restituiti* e *Documenti da verificare*.

Medici, igienisti e il titolare che è anche un professionista trovano, dopo *Da avvisare*, fino a quattro riquadri. Ognuno compare solo quando c'è qualcosa dentro, con il conteggio, e **Vedi l'elenco** apre la pagina con l'elenco:

- **Note da firmare**: le tue note cliniche ancora in bozza. Il riquadro dice anche quante sono *abbandonate* e quante sono su pazienti che non vedi più. Firmarle resta sempre un tuo gesto: [Diagnosi, prescrizioni e documenti](#lezione-diagnosi-prescrizioni-documenti).
- **Da confermare**: gli atti inviati per la conferma; oggi sono gli esami parodontali, di solito inviati dall'igienista. Nell'elenco vedi paziente, seduta, chi l'ha preparato e da quanti giorni aspetta; il clic apre la linguetta *Parodontale* del paziente. Finché non lo confermi l'esame resta *non confermato*: [La cartella parodontale](MANUALE_UTENTE.md#lezione-cartella-parodontale).
- **Restituite**: gli atti che hai preparato e che ti sono stati restituiti, con chi li ha restituiti, quando e il motivo. Se non vedi più la cartella di quel paziente, l'atto non si apre da qui.
- **Documenti da verificare**: gli esami importati dall'assistente e i documenti ripristinati. Si confermano paziente, tipo e data, non il contenuto dell'esame. L'igienista vede solo quelli che può confermare: [Esami e foto durante la visita](MANUALE_UTENTE.md#lezione-esami-in-seduta).

Se il programma non riesce a controllarli, al posto del riquadro compare un avviso ambra («Impossibile controllare…») con **Vedi l'elenco**.

Il titolare che non è un professionista questi riquadri non li vede, nemmeno **Note da firmare**, perché non apre la cartella clinica; il titolare che è anche dentista o igienista li vede come gli altri clinici.

#### Prossimi appuntamenti

L'elenco degli appuntamenti da ora in poi, con orario, paziente, prestazione, poltrona e stato. Le icone avvisano di un'**allerta clinica** (allergia, farmaci in corso o condizione clinica, ognuna con la sua icona; la segreteria vede solo l'icona neutra *Allerta clinica*, senza dettagli) o di una **visita di controllo scaduta**. I pulsanti *Programmato*, *Confermato*, *Presente* filtrano l'elenco per stato.

Dell'appuntamento scelto (nella classica quello sotto il puntatore) si vede la scheda: motivo, trattamento, orario e poltrona, **alert clinici**, contatti del paziente e **scadenze** (visite di controllo scadute, preventivi in attesa). È il riassunto da leggere prima di chiamare il paziente o di farlo accomodare.

#### Da sapere

- Quante righe mostrare e quanti giorni considerare lo decide l'amministratore in Impostazioni → Sistema.
- Il menu **Anteprima ruolo** (lezione successiva) cambia anche la dashboard: come segreteria vedi tutto lo studio.

#### Prova nel programma

Apri la dashboard, scegli il primo appuntamento della giornata e controlla se il paziente ha un'allerta clinica o una scadenza.

<a id="lezione-preventivi"></a>

## 7.1 Preventivi e avanzamento

*Dal piano al preventivo, stati e lavoro fatturabile.*

![L'avanzamento delle prestazioni di un preventivo.](img/academy/15-preventivo-avanzamento.png)

*L'avanzamento delle prestazioni di un preventivo.*

Il preventivo è l'offerta economica al paziente. In Oravelys nasce di solito dal piano di cura, e ne segue l'avanzamento.

**Per:** segreteria e amministratore; il medico li consulta e li verifica.

#### Creare un preventivo

Da **Preventivi → + Nuovo preventivo**: paziente, titolo, piano di cura collegato, validità. Con **Importa dal Piano di Cura** scegli le prestazioni del piano da includere: le voci partono non selezionate, **Seleziona tutte** le sceglie in blocco, e il riquadro compare solo se il preventivo ha un piano collegato; ogni riga porta il prezzo di listino, modificabile, con sconto e IVA. Le righe aggiunte a mano sono **righe libere**.

#### Descrizione delle righe

Quando aggiungi una riga puoi scrivere una **Descrizione (facoltativa)**, per esempio tipo e marca dell'allineatore. La descrizione di una riga già inserita si cambia con la **matita**, finché il preventivo è in *Bozza* o *Inviato*; dopo l'accettazione resta il testo approvato dal paziente.

#### Gli stati

*Bozza → Inviato → Accettato* (oppure *Rifiutato*); oltre la data di validità diventa *Scaduto*. Solo un preventivo **accettato** si può fatturare. Lo stato si cambia dal menu a tendina in alto nel dettaglio del preventivo.

Un preventivo accettato è quello approvato dal paziente: le sue righe non si aggiungono né si tolgono più, e **Aggiungi**, **Importa dal Piano di Cura** e il cestino non compaiono. Se ha documenti fiscali non annullati, non torna nemmeno a *Bozza*, *Inviato* o *Rifiutato*: prima si storna il documento con una nota di credito.

#### L'avanzamento

Il preventivo sa quante delle sue prestazioni sono state eseguite in seduta (per esempio *2 di 4 eseguite*). Quando un preventivo accettato ha righe eseguite, o righe libere, non ancora fatturate, nell'elenco e nel dettaglio compare l'etichetta **Fatturabile**: è il lavoro fatto e non ancora fatturato, il denaro fermo perché nessuno se n'è accorto.

#### Da sapere

- **Scritto da** dice chi ha preparato il preventivo. Con la visibilità «per medico» il medico vede tutti i preventivi dei pazienti che segue, anche quelli scritti da un collega o dalla segreteria.
- L'esecuzione si registra nella scheda di seduta, non qui.
- Le righe libere non hanno un'esecuzione e non entrano nel conteggio: un preventivo di 3 righe può dire *1 di 2 eseguite*.
- Il pulsante **Vai all'emissione** compare, nell'elenco e nel dettaglio, con la stessa regola di «Fatturabile», e apre la fatturazione già collegata a quel preventivo. Un medico o un igienista non lo trova sui preventivi scritti da un collega: li fattura chi li ha scritti, o la segreteria.
- «Fatturabile» è un'informazione, non un permesso: al momento dell'emissione il programma ricontrolla.

#### Prova nel programma

Apri il preventivo di *Luca Romano*, guarda l'avanzamento riga per riga e portalo ad *Accettato*.

<a id="lezione-richiami"></a>

## 7.3 Le visite di controllo

*Chi ricontattare e quando; registrare i contatti.*

![Registra contatto: il testo del promemoria, da copiare o da inviare per e-mail o WhatsApp.](img/academy/07-richiami.png)

*Registra contatto: il testo del promemoria, da copiare o da inviare per e-mail o WhatsApp.*

Le visite di controllo ricordano allo studio **chi** va ricontattato e **quando**: controlli semestrali, igiene, terapie da completare.

**Per:** segreteria, igienisti.

#### L'elenco

Ogni visita di controllo ha paziente, tipo, scadenza, **priorità** (alta, media, bassa) e **stato**:

| Stato | Significato |
|-------|-------------|
| Da contattare | nessun contatto ancora |
| Contattata | c'è stato un tentativo |
| In attesa | si aspetta una risposta |
| Confermata | l'appuntamento è fissato |
| Chiusa / Annullata | conclusa |

Quando la data prevista è passata, la visita di controllo può comparire anche come *Scaduta*: è un avviso sulla data, non uno stato.

Il pannello a destra elenca le visite di controllo urgenti.

#### Chi le vede

Con la visibilità «per medico» ([Agenda e visibilità](#lezione-impostazioni-agenda)) medici e igienisti vedono solo le visite di controllo dei pazienti che seguono. Segreteria e titolare le vedono tutte, e hanno anche la colonna **Medico** e questi filtri:

- **Tutte** e **Scadute**;
- **Senza medico di riferimento** — nella scheda del paziente non è indicato un medico di riferimento;
- **Medico non più attivo** — il medico di riferimento non lavora più nella sede.

Le ultime due sono da guardare con regolarità: se la segreteria non se ne occupa, nessuno contatta quei pazienti per il controllo. Il medico di riferimento si assegna in [Clinica e professionisti](#lezione-impostazioni-studio).

**Genera visite di controllo** lavora su tutta la sede. Con la visibilità «per medico» lo usano solo segreteria e titolare; con la visibilità «condivisa» anche medici e igienisti.

#### Registrare un contatto

Dal menu della visita di controllo, **Registra contatto**: canale (telefono, e-mail, WhatsApp), esito (risposto, non risponde, messaggio lasciato, confermato, rifiutato) e note. Lo storico dei contatti resta nella visita di controllo: chi chiama dopo di te sa cosa è già stato detto. Passando il mouse su una riga, il pannello a destra mostra lo storico di quella visita di controllo (esito, data e ora, note, chi ha chiamato); un clic sulla riga lo tiene fermo, comodo sul tablet. Dopo il salvataggio il nuovo contatto compare lì e la colonna Contatti mostra il numero e la data dell'ultimo. Il primo contatto porta la visita di controllo da «Da contattare» a «Contattata» da sola; gli altri passaggi (in attesa, confermata, chiusa) li fai tu dal menu della colonna Stato.

Nella stessa finestra c'è il **testo del promemoria** con il nome del paziente già inserito, e tre modi per mandarlo:

- **Invia per e-mail** — parte dal programma, all'indirizzo del paziente; le risposte arrivano all'e-mail dello studio;
- **Apri in WhatsApp** — si apre WhatsApp (app o WhatsApp Web dello studio) con il testo pronto: lo invii tu dal vostro WhatsApp Business;
- **Copia** — per incollarlo dove vuoi.

Con e-mail e WhatsApp il contatto si registra da solo (canale e «messaggio lasciato») e compare nello storico; se l'e-mail non parte, il programma lo dice e non registra niente. Il testo si cambia in [Impostazioni → Agenda → Visite di controllo](#lezione-impostazioni-documenti).

#### Da sapere

**Genera visite di controllo** crea le visite di controllo per i pazienti senza un controllo recente, con l'intervallo impostato dallo studio (sei mesi, se non è cambiato). Se un paziente ha già una visita di controllo aperta e ha superato anche il secondo intervallo, la visita di controllo diventa *Secondo richiamo* ad alta priorità. Nell'ambiente di prova nessun messaggio parte davvero verso i pazienti: l'e-mail arriva a te, e in WhatsApp scegli tu a chi mandarlo (i numeri dei pazienti sono fittizi).

#### Prova nel programma

Apri le visite di controllo, prendi la prima *da contattare* ad alta priorità e registra una telefonata con esito *messaggio lasciato*.

<a id="lezione-andamento-studio"></a>

## 7.7 Andamento dello studio

*Fatturato, appuntamenti annullati e non presentati, confronto fra mesi e sedi: la pagina del titolare.*

**Andamento dello studio** risponde in una pagina a tre domande del titolare: quanto si è fatturato, quanti appuntamenti saltano, come va ogni sede.

**Per:** titolare e amministratore dello studio. Nell'ambiente di prova scegli **il tuo nome — Amministratore** nel menu in alto. Le altre persone non vedono la voce **Analisi**.

> Nella demo e nell'ambiente di prova i numeri sono **inventati**: lo dice l'etichetta *Dati di esempio* in cima alla pagina. Non vengono dagli appuntamenti e dalle fatture che trovi in Oravelys. Negli studi veri la voce **Analisi** compare quando i report dell'account sono attivi.

#### Leggere la pagina

1. Nel menu a sinistra premi **Analisi**.
2. Leggi la **frase in alto**: periodo, fatturato netto e differenza dal periodo di confronto. Sotto c'è scritto fino a che giorno arrivano i dati.
3. Guarda i **quattro riquadri**: *Fatturato netto*, *Annullati*, *Non presentati*, *Non presentati automatici*. Accanto a ogni percentuale trovi i casi, per esempio *45 su 595*.
4. Scorri i grafici **mese per mese** e la tabella **Confronto fra le sedi** (solo con due o più sedi).

#### Cambiare che cosa si vede

- **Periodo**: un mese o un anno intero. Fai prima così: premi un mese su un grafico.
- **Confronta con**: *Stesso periodo dell'anno prima* oppure il mese precedente. Per i mesi con stagioni diverse, come agosto, il primo è più onesto.
- **Sede**: una sola sede o tutte.

#### Che cosa contano i numeri

| Voce | Che cosa c'è dentro |
|---|---|
| **Fatturato netto** | imponibile, senza IVA, di fatture, ricevute, parcelle e acconti emessi o pagati, nel mese della loro data. Una fattura stornata resta nel suo mese: la nota di credito si toglie nel mese in cui è emessa. Bozze e documenti annullati senza nota non contano |
| **Annullati** | appuntamenti annullati sul totale di quelli già passati |
| **Non presentati** | pazienti segnati come non presentati dal personale |
| **Non presentati automatici** | appuntamenti rimasti aperti, che il sistema ha chiuso di notte. Sono una deduzione: per questo stanno a parte |

**Il fatturato non è l'incassato**: una fattura emessa e non ancora pagata conta.

Il mese in corso si confronta con **gli stessi giorni** dell'altro periodo, non con il mese intero. *Punti* è la differenza fra due percentuali: da 6% a 7% è un punto in più. *Nessun dato* vuol dire che in quel periodo non risultano movimenti. Gli importi sono arrotondati all'euro: la somma delle sedi può differire di 1 € dal totale.

#### Che cosa farne

- **Annullati in crescita**: chi libera un posto lascia un buco. Prova l'[ottimizzazione dell'agenda](#lezione-ottimizzazione-agenda).
- **Non presentati in crescita**: controlla promemoria e conferme; quando succede si registra così: [Il paziente non si presenta](MANUALE_UTENTE.md#lezione-paziente-non-presentato).
- **Automatici alti**: qualcuno non chiude gli appuntamenti a fine giornata, e i numeri diventano meno affidabili: [La seduta dimenticata](MANUALE_UTENTE.md#lezione-seduta-dimenticata).
- **Fatturato in calo**: guarda i preventivi *fatturabili* e non ancora fatturati: [Preventivi e avanzamento](#lezione-preventivi).

#### Prova nel programma

Apri **Analisi**, premi il mese più basso sul grafico del fatturato e leggi la frase in alto: è un calo rispetto all'anno prima, o quel mese va sempre così?

<a id="lezione-fatturazione"></a>

## 7.2 Fatture, acconti e storni

*Saldo e acconto, vita di un documento, note di credito, intestazione.*

![L'elenco dei documenti fiscali.](img/academy/06-fatturazione.png)

*L'elenco dei documenti fiscali.*

La fatturazione parte da un preventivo **accettato** e ne ricopia le voci.

**Per:** segreteria e amministratore.

#### Quali prestazioni fatturare

In fatturazione scegli tu le **prestazioni del preventivo** da includere: all'apertura nessuna è spuntata, e **Seleziona tutte le fatturabili** le sceglie in blocco. Si possono fatturare solo prestazioni **eseguite**, e ognuna una volta sola; il resto resta per la fattura successiva. Gli acconti già emessi si scalano fino all'importo della fattura e l'eventuale resto passa alla fattura seguente. Dal preventivo, o dalla sua riga nell'elenco dei preventivi, il pulsante **Vai all'emissione** apre la fatturazione direttamente su quel preventivo. I preventivi già saldati prima di questa versione restano saldati.

#### Saldo o acconto

| Documento | Quando | Vincolo |
|-----------|--------|---------|
| **Fattura, ricevuta, parcella** (a saldo) | il lavoro è stato eseguito | le prestazioni scelte devono risultare eseguite |
| **Acconto** | incassi un anticipo su lavoro da fare (tipico in implantologia) | non supera il residuo del preventivo |

Se provi a emettere un documento a saldo su prestazioni non ancora eseguite, il programma rifiuta e **elenca quali mancano**: le registri in seduta, oppure emetti un acconto.

**L'acconto è un importo.** In *Nuova Fattura* scegli *Acconto* e scrivi quanto incassi, IVA compresa: la finestra mostra il totale del preventivo, gli acconti già fatti e il residuo. Il documento ha una riga «Acconto su preventivo …» (una per aliquota, se il preventivo ne ha più d'una, ripartita come nel preventivo).

**Il saldo scala gli acconti.** La fattura a saldo riporta le prestazioni scelte e, sotto, una riga negativa «Storno acconto … del …» per ogni acconto emesso: il totale è quello che il paziente deve ancora pagare. Non devi ricalcolare niente. Se c'è un acconto ancora in bozza, il saldo aspetta: emettilo o eliminalo prima. Ogni prestazione si fattura una volta sola: un preventivo può avere più fatture a saldo, ciascuna sulle prestazioni scelte. Per rifare un saldo elimina la bozza, oppure storna il documento emesso con una nota di credito.

#### La vita di un documento

*Bozza → Emessa → Pagata.* Una bozza si modifica e si elimina liberamente. Un documento **emesso** no: il suo numero è entrato nella sequenza, e un buco nella numerazione è un problema. Di un documento emesso non cambia più nulla: né tipo, data e righe, né scadenza, note e metodo di pagamento. Per correggerlo c'è la nota di credito.

Se hai premuto **Segna Pagata** per errore, **Riporta a Emessa**, nel dettaglio del documento, annulla il passaggio. Una nota di credito non si segna pagata.

#### Inviare il documento al paziente

Dal dettaglio di un documento emesso, **Email** invia il PDF all'e-mail del paziente scritta nel documento: il programma chiede conferma mostrando l'indirizzo, e dopo l'invio il dettaglio riporta «Inviata via e-mail a … il …». Una bozza o un documento annullato non si inviano. **PDF** scarica lo stesso documento, per allegarlo tu o archiviarlo; **Stampa** lo stampa. Il PDF contiene le prestazioni eseguite: invialo solo all'indirizzo del paziente. Nello studio di prova i pazienti sono fittizi: l'e-mail arriva a te, all'indirizzo con cui hai attivato la prova, e la conferma te lo dice.

#### Correggere un errore: la nota di credito

Dal dettaglio di un documento emesso o già pagato, **Storna con nota di credito**: il programma crea una nota di pari importo con segno opposto, collegata all'originale e con numerazione propria, e porta il documento originale ad *Annullato* conservandolo in archivio. Lo storno è sempre totale, e ogni documento si storna una volta sola. La nota di credito nasce solo così: in *Nuova Fattura* non è fra i tipi.

#### Documenti da rivedere

Se un medico o un igienista corregge una prestazione segnata «Eseguita» per errore e quella prestazione è già in un documento, in cima alla Fatturazione compare **Da rivedere**, con paziente, documento, prestazione e importo. Il motivo clinico non si vede.

- **Bozza**: eliminala, o togli la riga. Finché contiene la prestazione annullata, non si può emettere.
- **Documento emesso o pagato**: **Storna con nota di credito**. Lo storno è di tutto il documento: poi si rifà con le sole prestazioni giuste.

L'avviso sparisce da solo quando il documento è stornato o eliminato, o se la cura viene poi eseguita. Fino ad allora quella prestazione risulta già fatturata e non si fattura una seconda volta. Rimborsi e invii al Sistema Tessera Sanitaria: senti il commercialista.

#### A chi è intestata la fattura

Dipende dalla **modalità di fatturazione** scelta dall'amministratore (Impostazioni → Clinica), non da chi emette il documento. In *Nuova Fattura* la riga **Intestata a** la mostra, senza scelta:

- **Studio** (predefinita) — i documenti sono intestati allo studio, con la sua numerazione.
- **Medico** — i documenti sono intestati al medico del preventivo (parcella), con i suoi dati di fatturazione; i preventivi propongono le sue tariffe: [Le tariffe del medico](MANUALE_UTENTE.md#lezione-tariffe-medico).

Metodo di pagamento e scadenza proposti nei nuovi documenti si impostano in Impostazioni → Preventivi e fatture → Fatturazione.

#### Prova nel programma

Apri la fatturazione, filtra i documenti **Emessi** e aprine uno: prova **Storna con nota di credito** e guarda il risultato nell'elenco.

<a id="lezione-magazzino"></a>

## 7.4 Il magazzino

*Prodotti, soglie, movimenti e fornitori.*

Il magazzino tiene sotto controllo materiali, scorte e fornitori.

**Per:** tutti i ruoli (il menu Magazzino è aperto a tutti).

#### Prodotti

Ogni prodotto ha unità di misura, categoria, fornitore, costo e due soglie: **quantità minima** e **quantità di riordino**. Il colore dice lo stato della scorta:

- **rosso** — sotto il minimo;
- **giallo** — sotto il doppio del minimo, quasi esaurito;
- **verde** — scorta sufficiente.

#### Movimenti

Ogni variazione è un movimento: **carico** (merce ricevuta, con costo e documento di trasporto), **scarico** (consumo interno), **rettifica** (correzione d'inventario), **rientro** (reso al fornitore). La scorta è la somma dei movimenti: non si modifica a mano, così resta sempre spiegabile.

#### Fornitori

Anagrafica essenziale: ragione sociale, referente, contatti, note.

#### Prova nel programma

Apri il magazzino, trova un prodotto in rosso e registra un **carico** che lo riporti sopra la soglia.

<a id="lezione-accesso-urgenza"></a>

## 3.5 Accesso d'urgenza

*Curare adesso il paziente di un collega assente, con allergie e terapie davanti.*

Un paziente sta male, lo segue un collega che non c'è, e non c'è nemmeno la segreteria. L'**accesso d'urgenza** ti apre la sua cartella fino a stasera: vedi allergie e terapie prima di curarlo.

**Per:** dentisti, ortodontisti e chirurghi, negli studi con la visibilità «per medico» ([Agenda e visibilità](#lezione-impostazioni-agenda)). L'igienista, in urgenza, chiama un dentista. Con la visibilità «condivisa» non serve: vedi già tutti i pazienti.

#### Quando si usa

**Solo se devi curare il paziente adesso.** In tutti gli altri casi chiedi alla segreteria: quando ti fissa un appuntamento con quel paziente, lo vedi come gli altri tuoi pazienti.

#### Aprire la cartella

1. In **Pazienti** cerca il paziente per nome. **Accesso d'urgenza** compare quando non c'è nessun risultato, e anche sotto i risultati, alla riga *Non è fra questi?*: chi vedi in elenco può essere un omonimo.
2. Scrivi **cognome** e **nome** come sono in anagrafica, più la **data di nascita** oppure il telefono.
3. Scegli il **motivo**: *Dolore acuto*, *Gonfiore o ascesso*, *Trauma*, *Sanguinamento* o *Altro*. Con *Altro* lo scrivi tu.
4. Premi **Cerca il paziente**.
5. Alla domanda *È questa persona?* chiedi al paziente la data di nascita e controlla che coincida: con un omonimo leggeresti le allergie di un'altra persona. Se in anagrafica la data manca, il programma lo dice: aperta la cartella, controlla con il paziente che le ultime cure siano le sue. Poi premi **È questa persona: apri la cartella**.

Se il programma non lo trova, controlla come hai scritto il nome: non propone nomi simili, perché direbbe chi è paziente dello studio. Dopo molte ricerche in poco tempo si ferma e chiede di aspettare. Se continui a non trovarlo, **fatti dire a voce allergie, terapie, malattie e, se è il caso, gravidanza** prima di iniziare.

#### Che cosa puoi fare

- **Leggere tutta la cartella**: anamnesi e allerte, odontogramma, cartella parodontale, diagnosi, piani di cura, episodi, documenti e radiografie.
- **Scrivere solo nel Diario clinico** (linguetta **Cartella Clinica**): che cosa hai trovato e che cosa hai fatto. Per ogni farmaco dato o prescritto scrivi **farmaco, dose, quante volte al giorno e per quanti giorni**: in *Prescrizioni* non compare, e il collega lo legge da qui.

Tutto il resto è in sola lettura, prescrizioni comprese. A una nota già firmata si aggiunge scrivendone una nuova.

Preventivi, visite di controllo, prenotazioni e Copilot restano fuori.

La fascia in alto dice fino a che ora vale l'accesso: di solito mezzanotte, e mai meno di due ore. **Firma la nota prima che finisca.** Una bozza rimasta indietro si firma da *Note da firmare*, nella Dashboard. Se hai terminato, premi **Chiudi l'accesso**. Una cartella ancora aperta in urgenza si ritrova in cima alla pagina **Pazienti**.

#### Chi lo viene a sapere

Ogni accesso è scritto nel registro con il tuo nome e il motivo. In più compare un avviso nella Dashboard, che resta finché chi lo legge non preme **Ho visto**:

| Chi | Che cosa legge |
|---|---|
| Titolare | chi ha aperto quale cartella, quando e perché |
| Medico di riferimento del paziente | lo stesso, con l'invito a leggere nel Diario clinico cure e farmaci |
| Segreteria | solo che c'è un accesso *da regolarizzare*, senza il motivo |

#### Per la segreteria: regolarizzare la visita

1. Premi **Registra l'appuntamento** e scrivi la visita **a nome del dentista che ha curato**, nel giorno dell'accesso.
2. Segnalo subito **Presente**: un appuntamento passato rimasto *Programmato* nella notte diventa *Non presentato*, e sarebbe falso.
3. Se il giorno o l'orario non è accettato (festivo, fuori orario, poltrona occupata), usa il primo orario possibile e scrivi nelle note: *visita d'urgenza del …, ore …*.
4. Alla domanda *Avvisa il paziente* scegli **Non serve avvisarlo**: la visita c'è già stata.

Da quel momento il paziente è anche fra quelli del dentista, che ritrova la nota che ha scritto.

#### Prova nel programma

In **Pazienti** cerca un nome qualunque. Se vedi il pulsante **Accesso d'urgenza**, aprilo, guarda che cosa chiede e premi **Annulla**.

<a id="lezione-cercare-paziente"></a>

## 3.1 Trovare un paziente

*Ricerca, pazienti archiviati o eliminati e cosa dice ogni riga dell'elenco.*

![L'elenco dei pazienti.](img/academy/04-segreteria-pazienti.png)

*L'elenco dei pazienti.*

La sezione **Pazienti** è l'elenco di tutte le persone seguite dallo studio.

**Per:** tutti.

#### Come si cerca

Scrivi nome o cognome nella barra in alto: l'elenco si aggiorna mentre digiti. Puoi cercare anche per **codice fiscale**, scritto per intero: è cifrato nel database, e la ricerca lo confronta in modo esatto.

L'elenco mostra i pazienti in uso. Spunta **Mostra archiviati** per vedere anche quelli archiviati, segnati con l'etichetta **Archiviato**; un paziente archiviato si trova comunque con la ricerca. Per riportarlo nell'elenco usa l'icona **Riattiva paziente** sulla sua scheda nell'elenco.

#### Se non lo trovi

Negli studi con la visibilità «per medico» medici e igienisti trovano solo i pazienti che seguono. Se leggi *Nessun paziente fra quelli che segui*, il paziente può esserci ed essere seguito da un collega: **chiedi alla segreteria prima di registrarlo di nuovo**. Attento anche agli omonimi: chi vedi in elenco può essere un'altra persona. Se sei un dentista e devi curarlo adesso, usa il pulsante in fondo ai risultati: [accesso d'urgenza](#lezione-accesso-urgenza).

#### Archiviare o eliminare

Per più pazienti insieme spunta la **casella** in alto a destra di ogni scheda e usa **Archivia selezionati**: il programma chiede conferma nella stessa pagina. Con **Mostra archiviati** attivo le caselle servono a **Ripristina selezionati**. Archiviati e cancellati restano due cose distinte.

- L'icona **Archivia paziente** toglie il paziente dall'elenco senza perdere nulla;
- L'icona **Elimina paziente** è la cancellazione logica: il paziente sparisce da elenchi, agenda e visite di controllo, ma resta registrato e il titolare può ripristinarlo; i dati clinici già cancellati prima restano cancellati. Se il paziente ha dati clinici, solo un clinico può eliminarlo, anche il titolare se è un professionista (la segreteria e il titolare che non lo è no), e serve un motivo. Se il paziente ha appuntamenti futuri, il programma non lo elimina: prima vanno **cancellati**, spostarli non basta.

Solo il **titolare** vede **Pazienti cancellati**, l'elenco dei pazienti eliminati, con **Ripristina** per riportarli negli elenchi.

#### Cosa dice ogni scheda

Iniziali o foto, nome, età e città, telefono e codice fiscale, con il numero di visite e di piani. Un clic apre la **scheda paziente**, il punto di partenza di quasi tutto il lavoro clinico.

#### Prova nel programma

Apri l'elenco, cerca **Rossi** e apri la scheda di *Marco Rossi*: lo ritroverai in diverse lezioni.

<a id="lezione-diagnosi-prescrizioni-documenti"></a>

## 6.7 Diagnosi, prescrizioni e documenti

*Il diario clinico con firma e integrazioni, le diagnosi e le terapie in corso.*

Oltre a odontogramma e piani, la cartella del paziente raccoglie il diario, le diagnosi e le prescrizioni.

**Per:** medici e igienisti; la segreteria lavora solo con i documenti amministrativi.

#### Il diario clinico

La scheda **Cartella Clinica** è il diario, visita per visita: data, professionista, dente, prestazione, note cliniche e indicazioni per la volta successiva. Le note d'ingresso e d'uscita degli episodi compaiono qui con la loro etichetta.

#### Bozza, firma, integrazioni

Ogni nota ha uno **stato**, scritto in un'etichetta accanto alla nota:

| Etichetta | Cosa significa |
|---|---|
| **Bozza** | la nota si può ancora modificare, ma solo da chi l'ha scritta |
| **Firmata** | la nota è chiusa: il contenuto non si modifica più |
| **Annullata** | la nota non è più valida, ma resta leggibile con il motivo |
| **Precedente alla firma** | nota scritta prima che esistesse la firma: si legge e non si modifica |

La firma è sempre un gesto tuo, mai automatico. Apri la nota, salva le modifiche, poi premi **Firma**: il programma ricorda che dopo la firma la nota non si può più modificare e chiede di confermare con **Conferma la firma** (oppure **Non firmare**). Se hai modifiche non salvate, il pulsante resta spento: la firma riguarda la nota salvata. Le note preparate dal Copilot nascono sempre come **bozza**: le rivedi tu e le firmi tu.

Su una nota **firmata** puoi fare due cose:

- **Aggiungi integrazione** (nel riquadro *Integrazioni*): una correzione o un'aggiunta, con **Motivo**, **Testo** e, se vuoi, **Impatto (facoltativo)**. L'integrazione si legge sotto la nota, con data e autore; la nota resta com'era. La può fare qualunque clinico;
- **Annulla nota**: solo l'autore della nota firmata. Chiede il **Motivo dell'annullamento** e poi **Conferma annullamento**. L'operazione non si può disfare. La nota resta leggibile, con l'avviso «Annullata il … da …» e il motivo.

Sulla **propria bozza** l'autore può modificarla, firmarla o eliminarla con **Elimina bozza**: la bozza sparisce dal diario. Una bozza lasciata ferma a lungo, o scritta da un collega non più in servizio, è detta *abbandonata*: la può annullare un altro clinico (anche il titolare, se è un professionista), con un motivo. Una nota **precedente alla firma** non si annulla: si corregge con un'integrazione.

Le tue note ancora da firmare le trovi in **Note da firmare**: un riquadro della dashboard (con il conteggio) e una pagina che si apre da **Vedi l'elenco**. Apri la nota, rivedila e firmala. Se una bozza è su un paziente che non vedi più (ad esempio perché il medico di riferimento è cambiato), resta nell'elenco con l'etichetta «paziente non più visibile» e senza il collegamento alla cartella. La apri dall'elenco e ne leggi il testo; puoi solo firmarla (con **Conferma la firma**) o annullarla con un motivo, anche se non è abbandonata. Dopo la firma non potrai più aprirla né annullarla, e il resto della cartella di quel paziente non si apre.

#### Diagnosi e prescrizioni

Le **diagnosi** registrano cosa hai riscontrato, con il dente quando serve; quelle attive entrano nella fotografia di ogni episodio. Le patologie che l'odontogramma non ha, come pulpite, granuloma o frattura, si registrano qui (la lesione periapicale vista in radiografia ha anche una sua voce nell'odontogramma): [Registrare patologie e cure su un dente](MANUALE_UTENTE.md#lezione-odontogramma-patologie-cure). Le **prescrizioni** raccolgono farmaco, dosaggio, frequenza e durata: sono le *terapie in corso*, e quelle attive e non scadute entrano anch'esse nella fotografia dell'episodio.

Gli **alert** della scheda di seduta non vengono dalle prescrizioni, ma dall'anamnesi: **tutte** le allergie, le terapie con anticoagulanti, bifosfonati o cortisone, cardiopatie e coagulopatie, e le voci segnate come gravi o severe. Una terapia che deve comparire fra gli alert va quindi registrata anche nell'anamnesi.

#### I documenti

Radiografie, foto, scansioni 3D, referti e consensi stanno nella scheda **Documenti**: come caricarli, aprirli e correggerli lo spiega [Documenti, immagini e file 3D](MANUALE_UTENTE.md#lezione-documenti-immagini-3d). Un referto o una prescrizione si possono allegare anche mentre scrivi una diagnosi o una prescrizione: scegli il file e indica la sua data. Le radiografie no: caricale dalla scheda **Documenti**.

#### Prova nel programma

Apri la **Cartella Clinica** di *Marco Rossi*, leggi l'ultima nota del diario e guarda se è firmata.

<a id="lezione-copilot-limiti"></a>

## 8.3 Cosa fa il Copilot e cosa no

*Limiti, conferme e riservatezza delle conversazioni.*

Un assistente utile è anche un assistente di cui si conoscono i limiti.

**Per:** tutti.

#### Cosa fa

- Cerca e riassume i dati dello studio: agenda, pazienti, visite di controllo, preventivi, piani; in modalità clinica anche la cartella.
- Prepara azioni ripetitive (spostare un appuntamento, creare una visita di controllo o un preventivo) e le esegue **solo dopo la tua conferma**.
- Ti segnala cose da fare, per esempio le visite di controllo scadute.

#### Cosa non fa

- **Non registra atti clinici**: non segna prestazioni come eseguite e non cambia l'odontogramma. Diagnosi, prescrizioni e note le prepara solo in modalità clinica, e solo come anteprima.
- **In modalità amministrativa non dà indicazioni cliniche**, nemmeno generiche: niente farmaci, terapie o valutazioni di rischio. Rimanda al medico.
- **Non ha l'ultima parola**: un'informazione del Copilot si verifica nella scheda da cui proviene, come un appunto di un collega. Le risposte possono contenere errori.
- **Non esce dallo studio**: vede solo i dati del tuo studio, con i permessi del tuo ruolo.

#### Riservatezza

Le domande e i dati necessari a rispondere vengono elaborati da un servizio di intelligenza artificiale esterno. Prima di uscire passano da un **filtro** dello studio che sostituisce nomi e dati identificativi con pseudonimi, e li rimette nella risposta. Anche così, la regola resta: **non scrivere nelle domande dati che non servono**, e nell'ambiente di prova solo pazienti inventati.

L'assistente si presenta come intelligenza artificiale (obbligo di trasparenza dell'AI Act europeo): non è una persona, e lo dice.

#### Prova nel programma

Chiedi al Copilot di segnare come eseguita una prestazione di un paziente: guarda come risponde, poi fallo tu dalla scheda di seduta.

<a id="lezione-ambiente-prova-studio"></a>

## 9.6 Ambiente di prova e amministrazione dell'account

*Esercitarsi senza toccare i dati veri; sedi, esportazione, chiusura.*

Per chi usa Oravelys con i propri pazienti: provare senza rischi, gestire le sedi, esportare i dati e, se serve, chiudere l'account.

**Per:** titolare dello studio.

#### L'ambiente di prova dello studio

Quando è attivo, in alto compare il pulsante **Ambiente di prova**. Apre una copia dello studio con **pazienti di esempio**: i dati veri non si toccano. È il posto dove il personale nuovo si esercita e dove provi una funzione prima di usarla con i pazienti. Per tornare allo studio vero usa il pulsante con la freccia **Torna a …** in alto: sugli schermi più stretti resta la sola freccia.

Nell'ambiente di prova in alto c'è anche il menu **Anteprima ruolo**, per vedere lo studio come lo vedono medico, segreteria o amministratore: cambiano le schermate e le risposte del Copilot, e con **Amministratore** compaiono le Impostazioni dello studio di prova. Ciò che registri resta a tuo nome, e l'avviso con il tuo nome te lo ricorda quando scegli un'altra persona. Vedi la lezione [Medico, segreteria o amministratore](MANUALE_UTENTE.md#lezione-punto-di-vista).

L'Academy funziona anche lì: le lezioni con **Prova ora** ti portano nell'ambiente di prova.

#### Amministrazione dell'account

Il titolare ha una pagina in più, **Amministrazione account**, per l'account nel suo insieme:

- **Cliniche** — crea, modifica o elimina una clinica (*Nuova clinica*, *Modifica dati della clinica*, *Elimina clinica*), ed entra in una clinica per completarne le impostazioni (orari, poltrone, documenti…). È l'unico posto in cui si creano cliniche. Con **Entra** si entra sempre da titolare, anche se sei un professionista: in quella sede non compari in agenda e non apri la cartella clinica. Se lavori anche lì, aggiungiti come dentista o igienista da **Utenti**: è un utente a parte, con una sua password temporanea, e in quella sede compare come *Dentista* o *Igienista*. Nella sede in cui stai già lavorando, al posto di **Entra** c'è **Sei qui**. **Aggiungiti come admin** aggiunge il titolare a una sede in cui non c'è ancora, sempre da titolare; **Rimuoviti come admin** lo toglie e, quando non si può, è spento e, passandoci sopra, dice perché;
- **Utenti** — aggiunge gli utenti di una sede: ricevono per e-mail una password temporanea. Nella sua sede il titolare che è anche un professionista compare come *Titolare · Dentista* (o *Titolare · Igienista*);
- **Esportazione dei dati** — una copia completa dei dati, in un archivio protetto da una **password monouso** che compare una sola volta: va salvata subito;
- **Chiusura dell'account** — richiede prima di scaricare la copia dei dati, poi una conferma. La cancellazione definitiva avviene dopo un periodo di ripensamento, durante il quale si può annullare.

**Torna al lavoro**, in alto, porta alla dashboard della sede in cui sei. Dopo **Entra** in un'altra sede ci sei da titolare: per tornare a lavorare da professionista esci e rientra nella tua sede.

#### Da sapere

- La copia dei dati serve anche per gli obblighi del GDPR (portabilità) e prima di un trasferimento a un altro sistema.
- Nello studio di prova dell'Academy queste funzioni non ci sono: lo studio di prova scade da solo dopo 14 giorni, e viene cancellato con tutti i suoi dati dopo un ulteriore periodo.

#### Prova nel programma

Questa lezione descrive funzioni dello studio vero: nell'ambiente di prova non c'è niente da provare. Torna al [percorso del titolare](#lezione-percorso-titolare).

<a id="lezione-percorso-segreteria"></a>

## 2.1 Percorso della segreteria

*Agenda, accoglienza, preventivi, incassi e visite di controllo, giorno per giorno.*

Il percorso di chi organizza lo studio: telefono, agenda, accoglienza, preventivi, incassi e visite di controllo. Segui le tappe nell'ordine: ogni tappa rimanda alla lezione che la spiega.

**Per:** segreteria. Nell'ambiente di prova scegli **Segreteria** nel menu in alto.

#### 1. Le basi (primo giorno)

1. [L'interfaccia in un minuto](MANUALE_UTENTE.md#lezione-interfaccia) e [La dashboard](#lezione-dashboard).
2. [Trovare un paziente](#lezione-cercare-paziente) e [Registrare un nuovo paziente](MANUALE_UTENTE.md#lezione-nuovo-paziente): la registrazione è un tuo compito.
3. [Le viste dell'agenda](MANUALE_UTENTE.md#lezione-viste-agenda) e [Fissare un appuntamento](MANUALE_UTENTE.md#lezione-nuovo-appuntamento).

#### 2. La giornata tipo

| Momento | Cosa fai | Lezione |
|---|---|---|
| Apertura | dashboard: appuntamenti di oggi, allerte, scadenze e pazienti **da avvisare** (prenotazioni fatte da Giulia al telefono) | [La dashboard](#lezione-dashboard) |
| Mattina | conferme telefoniche: lo stato passa a *Confermato* | [Gestire gli appuntamenti](MANUALE_UTENTE.md#lezione-gestire-appuntamenti) |
| Arrivo del paziente | lo segni **Presente**: il medico sa che è in sala | [Dal paziente in sala alla visita](MANUALE_UTENTE.md#lezione-inizia-visita) |
| Telefonate | nuovi appuntamenti, spostamenti, annullamenti; dopo ognuno, *Avvisa il paziente* (WhatsApp o e-mail) | [Gestire gli appuntamenti](MANUALE_UTENTE.md#lezione-gestire-appuntamenti) |
| Uscita del paziente | preventivo, acconto o fattura | [Preventivi](#lezione-preventivi), [Fatture](#lezione-fatturazione) |
| Pomeriggio | visite di controllo da contattare: telefono, oppure il testo pronto per e-mail o WhatsApp | [Le visite di controllo](#lezione-richiami) |

#### 3. La settimana e il mese

- Preventivi **inviati** senza risposta e preventivi **fatturabili** (lavoro finito, non ancora fatturato): [Preventivi e avanzamento](#lezione-preventivi).
- Documenti da emettere, acconti, note di credito: [Fatture, acconti e storni](#lezione-fatturazione).
- Generazione delle visite di controllo e contatti: [Le visite di controllo](#lezione-richiami).
- Scorte e carichi di magazzino: [Il magazzino](#lezione-magazzino).

#### 4. I casi particolari

- Il paziente non si presenta: [Paziente non presentato](MANUALE_UTENTE.md#lezione-paziente-non-presentato).
- Un posto in agenda si libera e il Copilot propone come riempirlo: [Ottimizzazione dell'agenda](#lezione-ottimizzazione-agenda).
- Spostare un appuntamento legato a un piano di cura, o cambiare medico: [Spostare o annullare un appuntamento collegato](MANUALE_UTENTE.md#lezione-spostare-appuntamento-collegato).
- L'orario chiesto non è libero, è fuori orario, non è sulla griglia o l'ultimo orario della giornata è indicato: [I vincoli dell'agenda](MANUALE_UTENTE.md#lezione-vincoli-agenda).
- Un dentista ha aperto una cartella in urgenza e la visita è *da regolarizzare*: [Accesso d'urgenza](#lezione-accesso-urgenza).
- Alla registrazione leggi «Potrebbe esserci già», o un medico ti chiede di un paziente che non trova: [Registrare un nuovo paziente](MANUALE_UTENTE.md#lezione-nuovo-paziente).
- Una fattura da correggere: [Fatture, acconti e storni](#lezione-fatturazione).

#### 5. Cosa vede la segreteria, e cosa no

La segreteria organizza lo studio, non legge la cartella clinica.

- **Allerte**: dove il medico vede il dettaglio, tu vedi solo un'icona neutra, **Allerta clinica**, senza dire di cosa si tratta. Se l'ultimo orario della giornata è indicato, il programma dice solo *«Si può prenotare solo l'ultimo orario della giornata (dalle HH:mm).»*: [I vincoli dell'agenda](MANUALE_UTENTE.md#lezione-vincoli-agenda).
- **Documenti**: solo **Consenso informato** e **Documento amministrativo** ([Documenti, immagini e file 3D](MANUALE_UTENTE.md#lezione-documenti-immagini-3d)).
- **Niente cartella**: non vedi piani di cura, diario, odontogramma né note.
- **Prenotare dal piano**: nella scheda **Prestazioni da pianificare** il pulsante **Pianifica** fissa un appuntamento per una prestazione ancora da pianificare.
- **Preventivo**: con **Importa dal Piano di Cura** parti senza voci selezionate; scegli le prestazioni una per una oppure usa **Seleziona tutte**.
- **Stati dell'appuntamento**: puoi segnare *Presente*, ma non portare un appuntamento a *In corso* o *Completato*, e non puoi nemmeno toglierlo da questi stati: lo fa il medico in seduta.
- **Avanzamento**: vedi il conteggio, per esempio *2/4 eseguite*, ma non lo segni tu.

Nell'ambiente di prova, scegliendo *Segreteria* valgono anche i suoi permessi: niente cartella clinica né radiografie. Lo spiega [Medico, segreteria o amministratore](MANUALE_UTENTE.md#lezione-punto-di-vista).

L'**assistente alla poltrona** ha ancora meno: vede solo la seduta in corso, con le prestazioni previste, le allerte e gli esami. Può importare un esame e scattare una foto, che il dentista poi verifica. Le sue regole: [L'assistente alla poltrona](#lezione-assistente-poltrona).

#### 6. Il Copilot come aiuto

Per te il Copilot è **amministrativo**: trova orari liberi, sposta appuntamenti (con conferma), dice chi contattare. Non dà indicazioni cliniche. [Chiedere al Copilot](MANUALE_UTENTE.md#lezione-copilot).

#### Prova nel programma

Scegli **Segreteria** nel menu in alto, apri la dashboard e segui la tabella della giornata tipo dall'inizio alla fine.

<a id="lezione-percorso-medico"></a>

## 2.2 Percorso del medico

*Dalla prima visita alla fine della cura, con le sedute e i loro casi particolari.*

Il percorso del medico (dentista, chirurgo, ortodontista): dalla prima visita alla fine della cura, con le sedute e i loro casi particolari.

**Per:** medici. Nell'ambiente di prova sei la dottoressa Ferretti (dentista); per gli altri ruoli scegli il collega nel menu in alto.

#### 1. Le basi

1. [L'interfaccia](MANUALE_UTENTE.md#lezione-interfaccia), [La dashboard](#lezione-dashboard), [Medico, segreteria o amministratore](MANUALE_UTENTE.md#lezione-punto-di-vista).
2. [La scheda paziente](MANUALE_UTENTE.md#lezione-scheda-paziente) e [L'anamnesi e le allerte](MANUALE_UTENTE.md#lezione-anamnesi).

#### 2. Il ciclo di una cura

| Tappa | Cosa fai | Lezione |
|---|---|---|
| Prima visita | anamnesi, odontogramma (vista anatomica o schematica; niente si cancella, c'è lo storico del dente), radiografie | [L'odontogramma](MANUALE_UTENTE.md#lezione-odontogramma), [Registrare patologie e cure su un dente](MANUALE_UTENTE.md#lezione-odontogramma-patologie-cure), [Analisi AI delle radiografie](MANUALE_UTENTE.md#lezione-analisi-ai-radiografie) |
| Parodontale | rivedi e confermi gli esami parodontali preparati dall'igienista, o li fai tu; la classificazione la scegli tu | [La cartella parodontale](MANUALE_UTENTE.md#lezione-cartella-parodontale) |
| Diagnosi | diagnosi e prescrizioni | [Diagnosi, prescrizioni e documenti](#lezione-diagnosi-prescrizioni-documenti) |
| Piano | dal dente al piano di cura | [Genera piano di cura](MANUALE_UTENTE.md#lezione-genera-piano), [Il piano di cura](MANUALE_UTENTE.md#lezione-piano-di-cura) |
| Preventivo | la segreteria lo prepara dal piano; tu lo verifichi | [Preventivi e avanzamento](#lezione-preventivi) |
| Sedute | prenoti dal piano, esegui, registri | [Fissare un appuntamento](MANUALE_UTENTE.md#lezione-nuovo-appuntamento), [La scheda di seduta](MANUALE_UTENTE.md#lezione-scheda-seduta) |
| Controllo | cosa è cambiato visita dopo visita | [Lo storico degli episodi](MANUALE_UTENTE.md#lezione-storico-episodi) |

#### 3. La giornata in poltrona

1. Apri l'agenda o la dashboard: le **allerte** dei pazienti di oggi sono in evidenza.
2. Paziente *Presente* in sala → apri la **scheda di seduta** → **Inizia visita**: [Dal paziente in sala alla visita in corso](MANUALE_UTENTE.md#lezione-inizia-visita).
3. A fine visita registra gli esiti e chiudi la seduta: [La scheda di seduta](MANUALE_UTENTE.md#lezione-scheda-seduta).
4. Le sedute rimaste da registrare le trovi in **Già trascorsi oggi**.
5. Gli esami importati dall'assistente aspettano la tua conferma, alla voce **Documenti da verificare** della Dashboard: [Esami e foto durante la visita](MANUALE_UTENTE.md#lezione-esami-in-seduta). Se puoi, confermali con il paziente ancora presente.

#### 4. I casi particolari delle sedute

- La prestazione prevista non si fa: [Prestazione rinviata o non eseguita](MANUALE_UTENTE.md#lezione-prestazione-rinviata).
- Fai qualcosa che non era previsto, o registri la seduta di un collega: [Seduta fuori programma](MANUALE_UTENTE.md#lezione-seduta-fuori-programma).
- Hai dimenticato di iniziare la visita o di registrare la seduta: [Seduta dimenticata o già chiusa](MANUALE_UTENTE.md#lezione-seduta-dimenticata).
- Il paziente non è venuto: [Paziente non presentato](MANUALE_UTENTE.md#lezione-paziente-non-presentato).
- Un posto in agenda si libera e il Copilot propone come riempirlo; la casella «Non spostare» la metti tu: [Ottimizzazione dell'agenda](#lezione-ottimizzazione-agenda).
- Devi curare adesso il paziente di un collega assente: [Accesso d'urgenza](#lezione-accesso-urgenza).
- Oggi ti assiste un'altra persona e non vede la seduta: [L'assistente alla poltrona](#lezione-assistente-poltrona).
- L'appuntamento va spostato ma è legato al piano: [Spostare o annullare un appuntamento collegato](MANUALE_UTENTE.md#lezione-spostare-appuntamento-collegato).
- Paziente con anamnesi severa, conflitti d'orario: [I vincoli dell'agenda](MANUALE_UTENTE.md#lezione-vincoli-agenda). Per il paziente con una voce severa attiva nell'anamnesi il programma indica l'ultimo orario della giornata, così la sanificazione dopo la visita non ritarda gli altri pazienti.

#### 5. Il Copilot clinico

Per te il Copilot legge anche anamnesi, odontogramma e piani, e prepara scritture cliniche da confermare: [Copilot clinico](MANUALE_UTENTE.md#lezione-copilot-clinico) e [Cosa fa il Copilot e cosa no](#lezione-copilot-limiti).

#### 6. Le tue impostazioni

In **Impostazioni** trovi le tue schede personali; dove non imposti nulla valgono quelle dello studio:

- **Le mie tariffe** — prezzi tuoi diversi dal listino, se lo studio fattura a nome dei medici: [Le tariffe del medico](MANUALE_UTENTE.md#lezione-tariffe-medico);
- **Le mie visite di controllo** — intervalli e testo del promemoria per i pazienti la cui ultima visita è stata con te;
- **La mia fatturazione** — metodo di pagamento, scadenza, prefisso e IBAN delle parcelle a tuo nome;
- **Il mio calendario** — i giorni e le ore in cui sei in sede e le assenze: [Calendario delle presenze](MANUALE_UTENTE.md#lezione-calendario-presenze).

#### Prova nel programma

Apri la scheda di *Alessandro Neri*: guarda l'odontogramma, genera un piano di cura e prenota la prima prestazione. È il ciclo della cura in tre gesti.

<a id="lezione-percorso-igienista"></a>

## 2.3 Percorso dell'igienista

*Sedute di igiene, mantenimento, visite di controllo e collaborazione con il medico.*

Il percorso dell'igienista: sedute di igiene e mantenimento, visite di controllo periodiche, collaborazione con il medico.

**Per:** igienisti. Nell'ambiente di prova scegli **Gentili Michele — Igienista** nel menu in alto.

#### 1. Le basi

1. [L'interfaccia](MANUALE_UTENTE.md#lezione-interfaccia) e [La dashboard](#lezione-dashboard).
2. [La scheda paziente](MANUALE_UTENTE.md#lezione-scheda-paziente) e [L'anamnesi e le allerte](MANUALE_UTENTE.md#lezione-anamnesi): prima di ogni seduta leggi le allerte (anticoagulanti, cardiopatie, allergie).

#### 2. La seduta di igiene

I piani di cura li vedi e puoi prenotare le sedute, ma li crea il dentista: non c'è **Genera piano di cura**. In seduta registri gli esiti come sempre ([Il piano di cura](MANUALE_UTENTE.md#lezione-piano-di-cura)).


1. Paziente *Presente* → apri la **scheda di seduta** → **Inizia visita**: [Dal paziente in sala alla visita in corso](MANUALE_UTENTE.md#lezione-inizia-visita).
2. Registra l'esito delle prestazioni (igiene professionale, levigatura, fluoroprofilassi) e chiudi: [La scheda di seduta](MANUALE_UTENTE.md#lezione-scheda-seduta).
3. Se trovi qualcosa da segnalare al medico (una carie, una lesione), scrivilo nel diario clinico (l'odontogramma lo vedi, ma lo aggiorna il dentista; una cura fatta la registri come prestazione eseguita nella seduta, oppure nel diario clinico con il numero del dente): [L'odontogramma](MANUALE_UTENTE.md#lezione-odontogramma), [Registrare patologie e cure su un dente](MANUALE_UTENTE.md#lezione-odontogramma-patologie-cure), [Diagnosi, prescrizioni e documenti](#lezione-diagnosi-prescrizioni-documenti).
4. Se nella seduta fai il sondaggio parodontale, registralo nella linguetta **Parodontale** e invialo con **Invia al dentista**: lo conferma il dentista. [La cartella parodontale](MANUALE_UTENTE.md#lezione-cartella-parodontale).
5. Foto e scansioni si importano dalla seduta; confermi i dati di quelle importate dall'assistente, mentre le radiografie le verifica il dentista: [Esami e foto durante la visita](MANUALE_UTENTE.md#lezione-esami-in-seduta).

#### 3. Il mantenimento

- La visita di controllo successiva (sei mesi, di norma): [Le visite di controllo](#lezione-richiami). Con la visibilità «per medico» vedi solo quelle dei pazienti che segui.
- La prenotazione della seduta successiva: [Fissare un appuntamento](MANUALE_UTENTE.md#lezione-nuovo-appuntamento).

#### 4. I casi particolari

- [Prestazione rinviata o non eseguita](MANUALE_UTENTE.md#lezione-prestazione-rinviata) (per esempio paziente con sanguinamento che richiede il parere del medico).
- [Seduta fuori programma](MANUALE_UTENTE.md#lezione-seduta-fuori-programma): una fluoroprofilassi non prevista (se non è in nessun piano, la chiedi al dentista e intanto la scrivi nel Diario clinico).
- [Paziente non presentato](MANUALE_UTENTE.md#lezione-paziente-non-presentato).
- Oggi ti assiste un'altra persona e non vede la seduta: [L'assistente alla poltrona](#lezione-assistente-poltrona).
- Un posto in agenda si libera e il Copilot propone come riempirlo: [Ottimizzazione dell'agenda](#lezione-ottimizzazione-agenda).

#### 5. Il Copilot

Per l'igienista il Copilot è **amministrativo**: agenda, visite di controllo, anagrafica. Non legge i dati clinici e non dà indicazioni cliniche: per quelle c'è il medico. [Cosa fa il Copilot e cosa no](#lezione-copilot-limiti).

#### Prova nel programma

Scegli **Gentili Michele — Igienista** nel menu in alto e apri l'agenda: trova la prossima seduta di igiene e apri la sua scheda di seduta.
