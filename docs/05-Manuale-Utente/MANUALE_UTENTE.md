# Oravelys — Manuale utente

> Versione 15 dicembre 2026. Generato dalle lezioni dell'**Academy**, il manuale ufficiale dentro il programma (`tools/genera_manuale.py`): per correggerlo si corregge la lezione e si rigenera. Le schermate vengono dall'ambiente dimostrativo: nomi e dati dei pazienti sono fittizi.

## Indice

1. [Primi passi](#modulo-primi-passi) — Com'è fatto l'ambiente di prova, come ci si muove, chi sei e come si entra.
   - [1.1 Benvenuto nella prova](#lezione-benvenuto)
   - [1.2 L'interfaccia in un minuto](#lezione-interfaccia)
   - [1.3 La dashboard](#lezione-dashboard)
   - [1.4 Medico, segreteria o amministratore](#lezione-punto-di-vista)
   - [1.5 Accesso e password](#lezione-accesso-e-password)
   - [1.6 Blocco dello schermo e PIN](#lezione-blocco-schermo-pin)
2. [Percorsi di lavoro](#modulo-percorsi) — Le tappe per ruolo, dalle basi ai casi particolari: da qui si sceglie cosa studiare.
   - [2.1 Percorso della segreteria](#lezione-percorso-segreteria)
   - [2.2 Percorso del medico](#lezione-percorso-medico)
   - [2.3 Percorso dell'igienista](#lezione-percorso-igienista)
   - [2.4 Percorso del titolare](#lezione-percorso-titolare)
   - [2.5 Il viaggio del paziente](#lezione-percorso-paziente)
3. [Pazienti](#modulo-pazienti) — Trovare, registrare e conoscere un paziente, anamnesi compresa.
   - [3.1 Trovare un paziente](#lezione-cercare-paziente)
   - [3.2 Registrare un nuovo paziente](#lezione-nuovo-paziente)
   - [3.3 La scheda paziente](#lezione-scheda-paziente)
   - [3.4 L'anamnesi e le allerte](#lezione-anamnesi)
4. [Agenda e seduta](#modulo-agenda-e-seduta) — Dalla prenotazione alla registrazione di ciò che è stato fatto in poltrona.
   - [4.1 Le viste dell'agenda](#lezione-viste-agenda)
   - [4.2 Fissare un appuntamento](#lezione-nuovo-appuntamento)
   - [4.3 Gestire gli appuntamenti](#lezione-gestire-appuntamenti)
   - [4.4 Dal paziente in sala alla visita in corso](#lezione-inizia-visita)
   - [4.5 La scheda di seduta](#lezione-scheda-seduta)
   - [4.6 Ottimizzazione dell'agenda](#lezione-ottimizzazione-agenda)
5. [Sedute: casi particolari](#modulo-sedute-casi-particolari) — Quando le cose non vanno come previsto: assenze, rinvii, spostamenti, dimenticanze, vincoli.
   - [5.1 Paziente non presentato](#lezione-paziente-non-presentato)
   - [5.2 Prestazione rinviata o non eseguita](#lezione-prestazione-rinviata)
   - [5.3 Seduta fuori programma](#lezione-seduta-fuori-programma)
   - [5.4 Seduta dimenticata o già chiusa](#lezione-seduta-dimenticata)
   - [5.5 Spostare o annullare un appuntamento collegato](#lezione-spostare-appuntamento-collegato)
   - [5.6 I vincoli dell'agenda](#lezione-vincoli-agenda)
6. [Clinica](#modulo-clinica) — Odontogramma, piani di cura, storico degli episodi, documenti e analisi AI.
   - [6.1 L'odontogramma](#lezione-odontogramma)
   - [6.2 La cartella parodontale](#lezione-cartella-parodontale)
   - [6.3 Dal dente al piano: «Genera piano di cura»](#lezione-genera-piano)
   - [6.4 Il piano di cura](#lezione-piano-di-cura)
   - [6.5 Lo storico degli episodi](#lezione-storico-episodi)
   - [6.6 Diagnosi, prescrizioni e documenti](#lezione-diagnosi-prescrizioni-documenti)
   - [6.7 Analisi AI delle radiografie](#lezione-analisi-ai-radiografie)
7. [Amministrazione](#modulo-amministrazione) — Preventivi, fatture, visite di controllo, magazzino, listino e tariffe.
   - [7.1 Preventivi e avanzamento](#lezione-preventivi)
   - [7.2 Fatture, acconti e storni](#lezione-fatturazione)
   - [7.3 Le visite di controllo](#lezione-richiami)
   - [7.4 Il magazzino](#lezione-magazzino)
   - [7.5 Prestazioni e listino](#lezione-prestazioni-listino)
   - [7.6 Le tariffe del medico](#lezione-tariffe-medico)
8. [Copilot AI](#modulo-copilot) — L'assistente che legge i dati dello studio: modalità, domande, conferme e limiti.
   - [8.1 Chiedere al Copilot](#lezione-copilot)
   - [8.2 Copilot clinico](#lezione-copilot-clinico)
   - [8.3 Cosa fa il Copilot e cosa no](#lezione-copilot-limiti)
9. [Impostazioni della clinica](#modulo-impostazioni) — Per il titolare e l'amministratore: dati, persone, agenda, documenti, Copilot.
   - [9.1 Clinica e professionisti](#lezione-impostazioni-studio)
   - [9.2 Agenda e visibilità](#lezione-impostazioni-agenda)
   - [9.3 Calendario delle presenze](#lezione-calendario-presenze)
   - [9.4 Preventivi, fatture, visite di controllo e sistema](#lezione-impostazioni-documenti)
   - [9.5 Copilot e AI](#lezione-impostazioni-ai)
   - [9.6 Ambiente di prova e amministrazione dell'account](#lezione-ambiente-prova-studio)
10. [Riferimento](#modulo-riferimento) — Le parole del programma, con il loro significato preciso.
   - [10.1 Glossario](#lezione-glossario)

---

<a id="modulo-primi-passi"></a>

## 1. Primi passi

*Com'è fatto l'ambiente di prova, come ci si muove, chi sei e come si entra.*

<a id="lezione-benvenuto"></a>

### 1.1 Benvenuto nella prova

*Cosa trovi nel tuo ambiente e come usare l'Academy.*

Questo è il **tuo** ambiente di prova di Oravelys. È uno studio completo, già avviato: pazienti con la loro storia clinica, un'agenda piena, piani di cura, preventivi, fatture, visite di controllo e magazzino. Il medico principale dello studio sei tu: appuntamenti, visite e piani a nome della dottoressa Ferretti sono i tuoi.

L'Academy è il **manuale del corso**: ogni lezione spiega una funzione o un caso, e i **percorsi di lavoro** mettono in fila le lezioni per ruolo, dal primo giorno ai casi particolari.

#### Come usare l'Academy

1. Leggi le lezioni di **Primi passi** (questa e le tre successive): bastano dieci minuti.
2. Scegli il **percorso** del tuo ruolo: [segreteria](#lezione-percorso-segreteria), [medico](#lezione-percorso-medico), [igienista](#lezione-percorso-igienista) o [titolare dello studio](#lezione-percorso-titolare).
3. Ogni lezione finisce con **Prova ora**, che ti porta nel punto esatto dell'applicazione di cui parla.

#### Cosa puoi fare nell'ambiente di prova

- **Tutto.** Crea pazienti, sposta appuntamenti, registra sedute, emetti fatture. Niente esce dall'ambiente: nessun paziente riceve messaggi o e-mail. Le e-mail destinate ai pazienti, come l'invio di una fattura, arrivano a te, all'indirizzo con cui hai attivato la prova.
- **Guardare lo studio con gli occhi degli altri.** Dal menu in alto a destra puoi diventare la segreteria, un collega o l'amministratore dello studio: lo spiega la lezione [Medico, segreteria o amministratore](#lezione-punto-di-vista).
- **Ricominciare da capo.** Dalla pagina iniziale dell'Academy, **Ripristina i dati di esempio** riporta lo studio com'era il primo giorno, con le date di oggi (fino a 10 volte al giorno). I tuoi progressi nell'Academy restano.

#### Da sapere

- La prova dura **14 giorni**. I giorni che restano sono indicati in alto, accanto ad *Ambiente demo*.
- È un ambiente dimostrativo: **non inserire dati di pazienti reali**. I pazienti che trovi sono inventati.
- Gli altri professionisti (un chirurgo, un'ortodontista, un igienista, la segreteria) servono a rendere lo studio realistico: non possono accedere, l'ambiente è solo tuo. Per lo stesso motivo nello studio di prova i professionisti non hanno un indirizzo e-mail.

#### Prova nel programma

Apri la dashboard e guarda cosa c'è in programma oggi. Poi torna qui: la prossima lezione spiega com'è fatta l'interfaccia.

<a id="lezione-interfaccia"></a>

### 1.2 L'interfaccia in un minuto

*Menu, contenuto, pannello laterale, spazio sul tablet, tema chiaro o scuro e striscia degli errori.*

![La segnalazione di un errore: cosa non è riuscito e perché.](img/academy/20-pannello-errori.png)

*La segnalazione di un errore: cosa non è riuscito e perché.*

Ogni schermata di Oravelys ha la stessa struttura: dopo cinque minuti sai sempre dove guardare.

**Per:** tutti.

#### Le tre zone

- **Menu a sinistra**: Academy, Dashboard, Copilot AI, Agenda, Pazienti, Preventivi, Fatturazione, Visite di controllo, Magazzino, Prestazioni e Impostazioni (per medici e igienisti solo le schede personali: tariffe, visite di controllo, fatturazione e calendario). Le voci cambiano con il ruolo: la segreteria non vede ciò che è solo clinico; negli studi veri il titolare ha in più **Amministrazione** e, se è anche dentista o igienista, in Impostazioni trova le schede dell'amministratore più le sue.
- **Contenuto al centro**: la sezione in cui stai lavorando.
- **Pannello a destra**, sugli schermi larghi: indicatori e scorciatoie della sezione (per esempio le visite di controllo urgenti o le scorte in esaurimento).

In alto trovi il nome della sezione in cui sei, il nome dello studio, la data di oggi, il menu **Anteprima ruolo** (nell'ambiente di prova) e, a destra, il tuo nome con la tua foto: cliccandolo puoi uscire o scegliere il tema. Sugli schermi più stretti alcune di queste voci si nascondono per fare spazio.

#### Più spazio sul tablet

- **Riduci menu**, in fondo al menu, lo riduce alle sole icone; lo stesso pulsante lo riallarga.
- Il pulsante in alto nel pannello destro lo **nasconde**; una striscia sottile sul bordo lo riapre.

Le due scelte restano memorizzate sul dispositivo: sul tablet puoi lavorare con menu ridotto e pannello nascosto, sul computer con tutto aperto.

#### Chiaro o scuro

Il colore del menu e il tema di tutto l'account (tutte le sedi) li sceglie il titolare, in **Impostazioni → Clinica**, riquadro **Aspetto** ([Clinica e professionisti](#lezione-impostazioni-studio)).

Ognuno può cambiare il tema solo per sé: clicca il tuo nome in alto a destra e, sotto **Tema**, scegli:

- **Come lo studio** — il tema deciso dal titolare; è la scelta di partenza;
- **Automatico** — chiaro o scuro come il dispositivo;
- **Chiaro** o **Scuro**.

La scelta resta sul dispositivo, anche dopo l'uscita: chi accede dopo di te dallo stesso computer la ritrova, e può cambiarla allo stesso modo.

#### Quando qualcosa non va

Se un'operazione non riesce compare una **striscia rossa in fondo alla schermata**, sempre nello stesso punto. Dice tre cose:

1. **cosa** non è riuscito;
2. **perché**, con i dati concreti che lo impediscono (per esempio il numero della fattura collegata);
3. **cosa fare**, quando c'è un'alternativa.

La striscia resta finché non la chiudi con la ✕. Se l'amministratore ha attivato gli **errori intelligenti** (Impostazioni → Sistema), il messaggio tecnico viene riscritto in linguaggio semplice; il testo originale resta sotto *Dettaglio tecnico*, ed è quello da riportare all'assistenza insieme a orario e codice.

#### Prova nel programma

Riduci il menu, passa da una sezione all'altra e osserva come cambia il pannello a destra. Poi riallarga il menu. Infine clicca il tuo nome in alto a destra, scegli il tema **Scuro** e torna a **Come lo studio**.

<a id="lezione-dashboard"></a>

### 1.3 La dashboard

*Indicatori, prossimi appuntamenti, allerte e scadenze.*

![La dashboard: «Da avvisare», indicatori, prossimi appuntamenti e scheda dell'appuntamento scelto.](img/academy/02-segreteria-dashboard.png)

*La dashboard: «Da avvisare», indicatori, prossimi appuntamenti e scheda dell'appuntamento scelto.*

La dashboard è la prima schermata dopo l'accesso: in un colpo d'occhio dice com'è la giornata e cosa aspetta una decisione.

**Per:** tutti. Il medico vede i propri appuntamenti, la segreteria e l'amministratore l'intero studio.

#### Gli indicatori in alto

- **Pazienti** e **Oggi**: quanti pazienti segue lo studio e quanti appuntamenti ci sono oggi.
- **Preventivi inviati**: offerte consegnate e in attesa di risposta.
- **Piani attivi**, divisi in *Bozza*, *Da decidere*, *Accettati*, *Rifiutati*. Molti piani *da decidere* sono lavoro che aspetta il paziente.
- **Occupazione oggi**: quanto sono piene le poltrone, con previsti, completati e annullati.

#### Da avvisare

Compare solo quando c'è qualcosa da fare: i pazienti a cui va comunicata una **prenotazione**, uno **spostamento** o una **cancellazione** e che nessuno ha ancora avvisato. Ci finiscono le operazioni fatte da **Giulia** al telefono (l'e-mail l'ha già mandata lei: resta da decidere WhatsApp) e quelle per cui qualcuno ha scelto «Più tardi». **Avvisa** apre la finestra [Avvisa il paziente](#lezione-gestire-appuntamenti); se gli avvisi sono più d'uno, **Avvisa uno dopo l'altro** li propone in fila.

#### Note da firmare, Da confermare, Restituite

Medici, igienisti e il titolare che è anche un professionista trovano, sotto *Da avvisare* e prima degli indicatori, fino a tre riquadri. Ognuno compare solo quando c'è qualcosa dentro, con il conteggio, e **Vedi l'elenco** apre la pagina con l'elenco:

- **Note da firmare**: le tue note cliniche ancora in bozza. Il riquadro dice anche quante sono *abbandonate* e quante sono su pazienti che non vedi più. Firmarle resta sempre un tuo gesto: [Diagnosi, prescrizioni e documenti](#lezione-diagnosi-prescrizioni-documenti).
- **Da confermare**: gli atti inviati per la conferma; oggi sono gli esami parodontali, di solito inviati dall'igienista. Nell'elenco vedi paziente, seduta, chi l'ha preparato e da quanti giorni aspetta; il clic apre la linguetta *Parodontale* del paziente. Finché non lo confermi l'esame resta *non confermato*: [La cartella parodontale](#lezione-cartella-parodontale).
- **Restituite**: gli atti che hai preparato e che ti sono stati restituiti, con chi li ha restituiti, quando e il motivo. Se non vedi più la cartella di quel paziente, l'atto non si apre da qui.

Se il programma non riesce a controllarli, al posto del riquadro compare un avviso ambra («Impossibile controllare…») con **Vedi l'elenco**.

Il titolare che non è un professionista questi riquadri non li vede, nemmeno **Note da firmare**, perché non apre la cartella clinica; il titolare che è anche dentista o igienista li vede come gli altri clinici.

#### Prossimi appuntamenti

L'elenco degli appuntamenti da ora in poi, con orario, paziente, prestazione, poltrona e stato. Le icone avvisano di un'**allerta clinica** (⚠; la segreteria vede solo l'icona neutra *Allerta clinica*, senza dettagli), di una terapia in corso o di una **visita di controllo scaduta**. I pulsanti *Programmato*, *Confermato*, *Presente* filtrano l'elenco per stato.

Cliccando un appuntamento, a destra compare la sua scheda: motivo, trattamento, orario e poltrona, **alert clinici**, contatti del paziente e **scadenze** (visite di controllo scadute, preventivi in attesa). È il riassunto da leggere prima di chiamare il paziente o di farlo accomodare.

#### Da sapere

- Quante righe mostrare e quanti giorni considerare lo decide l'amministratore in Impostazioni → Sistema.
- Il menu **Anteprima ruolo** (lezione successiva) cambia anche la dashboard: come segreteria vedi tutto lo studio.

#### Prova nel programma

Apri la dashboard, clicca il primo appuntamento della giornata e controlla se il paziente ha un'allerta clinica o una scadenza.

<a id="lezione-punto-di-vista"></a>

### 1.4 Medico, segreteria o amministratore

*Anteprima ruolo: guardare la clinica con gli occhi degli altri ruoli; il Copilot segue la persona, le registrazioni restano a tuo nome.*

In uno studio vero medico, igienista, segreteria e amministratore usano lo stesso programma in modo diverso. Nell'ambiente di prova li provi tutti senza cambiare utente.

**Per:** chi usa l'ambiente di prova o lo studio dimostrativo.

#### Il menu in alto

In alto, accanto alla campanella, c'è il menu **Anteprima ruolo**: una tendina con il ruolo di ognuno tra parentesi. Sugli schermi più stretti la scritta «Anteprima ruolo» si nasconde e resta la tendina. È un'anteprima: ti fa vedere lo studio come lo vede un altro ruolo, non ti trasforma in un'altra persona.

- **Il tuo nome — Dentista**: la vista del medico, con agenda, pazienti e cartella clinica.
- **Gli altri professionisti** (ortodontista, chirurgo, igienista): lo studio dal loro punto di vista.
- **Segreteria**: l'intero studio, tutti gli appuntamenti e i pazienti, preventivi e fatture di tutti.
- **Il tuo nome — Amministratore**: le **Impostazioni** dello studio (orari, slot, professionisti, fatturazione, Copilot). Solo nel tuo studio di prova.

Il cambio è immediato e non richiede di uscire.

Quando scegli una persona diversa da te, sotto la tendina compare un avviso con il tuo nome: **Le registrazioni vanno a nome di …**, che sugli schermi più stretti diventa **A nome di …** e sul telefono una matita accanto al nome. Ricorda che l'anteprima non cambia l'autore.

#### Cosa cambia davvero

- **Le schermate**: ogni ruolo vede le sue voci di menu e i suoi dati. La **scheda di seduta** e lo **storico degli episodi** sono clinici; la **registrazione di un nuovo paziente** è di solito della segreteria, ma la possono fare anche i ruoli clinici.
- **Il Copilot**: risponde come la persona scelta. Con un medico è **clinico** (legge anamnesi, odontogramma, piani); con igienista e segreteria è **amministrativo** (agenda, anagrafica, preventivi, fatture, visite di controllo). Lo spiega la lezione [Copilot clinico](#lezione-copilot-clinico).
- **Con Amministratore** compaiono le Impostazioni, e il server ti riconosce come amministratore del solo studio di prova, o del solo ambiente di prova del tuo studio.

#### Da sapere

La persona cambia l'interfaccia, **non i permessi**: fuori dalla chat del Copilot l'account di prova vede tutti i dati, cartella clinica compresa, anche scegliendo *Segreteria*. In uno studio vero i limiti del ruolo (per esempio niente cartella clinica per la segreteria e l'assistente) li applica il server.

L'anteprima cambia **cosa vedi e come risponde il Copilot**, non **chi firma**: ciò che registri (una seduta, una nota) resta a tuo nome, come ricorda l'avviso **Le registrazioni vanno a nome di …**. In uno studio vero ognuno entra con le proprie credenziali.

#### Prova nel programma

Apri l'agenda, apri **Anteprima ruolo**, scegli **Segreteria** e guarda come cambiano gli appuntamenti mostrati e che compare l'avviso sull'autore. Poi passa a **Amministratore** e apri le Impostazioni dal menu. Torna infine al tuo nome.

<a id="lezione-accesso-e-password"></a>

### 1.5 Accesso e password

*Primo accesso, password temporanea, password dimenticata.*

Come si entra, come si cambia la password e cosa fare se la si dimentica.

**Per:** tutti.

#### Il primo accesso

1. Nella pagina di accesso scrivi e-mail e password. Al primo ingresso la password è **temporanea**: l'hai ricevuta per e-mail quando è stato creato il tuo account.
2. Il programma chiede subito una **password definitiva** (almeno 8 caratteri), da scrivere due volte. Fino a quel momento non si prosegue.

Se la stessa e-mail appartiene a più studi o sedi, dopo la password scegli **dove vuoi accedere**.

Negli studi veri il **titolare**, al primo accesso, risponde anche, una volta sola, alla domanda **Sei anche un professionista?** (per gli account già attivi: al primo accesso dopo l'aggiornamento). La spiega il [percorso del titolare](#lezione-percorso-titolare).

#### Password dimenticata

1. Nella pagina di accesso premi **Password dimenticata?** e scrivi la tua e-mail.
2. Ricevi un **codice temporaneo**, valido **30 minuti**. Se l'e-mail non arriva, guarda anche nella posta indesiderata.
3. Entra scrivendo il codice al posto della password: il programma ti chiede subito di sceglierne una nuova.

#### Casi particolari

- **Non sei stato tu a chiedere il codice?** Ignora l'e-mail: la tua password continua a funzionare. Il codice smette di valere dopo 30 minuti o appena scegli una nuova password.
- **Hai chiesto il codice due volte?** Vale solo l'ultimo.
- **Il codice è scaduto?** Ripeti la richiesta: ne arriva uno nuovo.
- **La prova è terminata?** All'accesso compare *La tua prova è terminata*: i dati restano per un periodo, poi l'ambiente viene cancellato.

#### Da sapere

- Per motivi di sicurezza la pagina risponde allo stesso modo anche quando l'e-mail non è registrata: non rivela chi ha un account.
- Le e-mail del programma arrivano dal mittente dello studio, con il logo Oravelys: diffida di messaggi che chiedono la password in altro modo.

#### Prova nel programma

Esci dal programma (dal tuo nome in alto a destra) e prova **Password dimenticata?** con il tuo indirizzo. Rientra pure con la tua password: resta valida.

<a id="lezione-blocco-schermo-pin"></a>

### 1.6 Blocco dello schermo e PIN

*Perché lo schermo si blocca, il PIN di 4 cifre, «Blocca ora», sessione di una giornata e impostazioni per ruolo.*

Lo schermo si blocca da solo quando non lo usi, ma non perdi niente: si riprende con un PIN di 4 cifre. Così un PC lasciato acceso non è aperto a chiunque passi.

**Per:** tutti; le impostazioni le cambia l'amministratore.

#### Perché si blocca

Se per un po' non tocchi il programma, compare la schermata **Schermo bloccato** sopra la pagina. Sotto non cambia nulla: la pagina e il lavoro non salvato restano com'erano. Non vieni mai mandato fuori dal programma per inattività.

Dopo quanti minuti dipende dal tuo ruolo (di solito 15 per la segreteria, 60 per medici e igienisti, 30 per il titolare e gli amministratori; il titolare che è anche dentista o igienista segue i minuti di medici e igienisti, ma in una sede in cui è entrato con **Entra** quelli del titolare). L'amministratore può cambiarli.

#### Il primo PIN

Subito dopo l'accesso, se per il tuo ruolo il blocco è attivo, il programma ti chiede di scegliere un **PIN di 4 cifre**: scrivilo due volte e premi **Salva PIN**. I PIN troppo facili da indovinare, come 1111 o 1234 (cifre tutte uguali o in sequenza), non sono accettati. Lo chiede una volta sola per accesso; con **Più tardi** lo rimandi, e senza PIN lo sblocco chiede la password. Se lo scegli dopo qualche minuto, da **Cambia PIN**, serve la password.

Se per il tuo ruolo il blocco è su *Mai*, il PIN non serve e non viene chiesto.

#### Sbloccare

1. Scrivi le 4 cifre del **PIN**: lo sblocco parte da solo all'ultima cifra.
2. Se non lo ricordi, scegli **Usa la password** e scrivi la password dell'account.

Se il PIN è sbagliato il programma dice quanti tentativi restano. Dopo **5 tentativi sbagliati (PIN o password)** la sessione si chiude e devi accedere di nuovo con la password. **Esci**, nella schermata di blocco, chiude la sessione subito.

#### Bloccare quando vuoi

Prima di lasciare la postazione premi **Blocca ora**: la trovi nel menu del tuo nome in alto a destra, oppure con la scorciatoia **Ctrl+Alt+L**.

#### Cambiare il PIN

Dal menu del tuo nome scegli **Cambia PIN**: serve sempre la **password** attuale, così chi trova il PC sbloccato non può scegliere un PIN al posto tuo; poi scrivi il nuovo PIN due volte.

#### La sessione di una giornata

Il programma ti tiene collegato per una giornata di lavoro, **14 ore** dal login. Il rinnovo avviene in silenzio, mentre lavori: non perdi la pagina a metà. Passate le 14 ore compare la pagina di accesso con il messaggio *Sessione terminata, accedi di nuovo*: il login si fa una volta al mattino.

#### Durante una seduta

Mentre una seduta è in corso il blocco può restare sospeso, così il medico che opera non trova lo schermo chiuso. È un'impostazione della clinica: se è attiva, finita la seduta il conteggio dei minuti riparte da zero. La sospensione ha un limite: dopo la **durata massima** dall'inizio della seduta (180 minuti, modificabile) il blocco torna a valere anche se la seduta è ancora aperta. Dopo il limite lo schermo si blocca solo se nessuno usa il programma per i minuti previsti per il ruolo (per esempio 3 ore di seduta più 60 minuti senza toccare il PC).

#### Impostazioni (amministratore)

In **Impostazioni → Sistema → Blocco dello schermo** si scelgono i minuti per ogni ruolo: *Segreteria*, *Medici e igienisti*, *Titolare e amministratori*. I valori sono 5, 10, 15, 30, 60, 120 minuti oppure **Mai**, e c'è la casella **Non bloccare durante una seduta in corso**, con sotto la **Durata massima della sospensione in seduta** (da 60 a 300 minuti, predefinita 180). Premi **Salva**.

- **Mai** serve per il PC della poltrona, dove il medico ha le mani occupate. Vale per tutto il ruolo, non per la sola postazione: chi lo sceglie decide che nessuno di quel ruolo avrà il blocco automatico, neppure su un portatile in sala d'attesa. Usalo con giudizio: la responsabilità di quel PC è della clinica.
- **Azzera PIN**: se un collega dimentica il PIN, in **Impostazioni → Professionisti** seleziona il professionista e premi **Azzera PIN**. Alla volta successiva sceglierà un PIN nuovo.
- **Esci da tutti i dispositivi**: dal menu del tuo nome, chiude le tue sessioni su tutti i computer e tablet. Utile se hai dimenticato aperto un PC altrove. Le altre postazioni escono al primo rinnovo, entro qualche minuto. Se invece pensi che qualcuno conosca la tua password, **cambia la password**: chiude già le altre sessioni, e chi la conosceva non può più rientrare.

#### Casi particolari

- **Più schede aperte.** L'inattività è condivisa: se lavori in una scheda, le altre non si bloccano. Se una scheda si blocca, anche le altre chiedono il PIN.
- **Password cambiata o account disattivato.** Le sessioni aperte si chiudono: al rinnovo successivo serve di nuovo il login.
- **Demo pubblica condivisa.** Nella demo pubblica l'account è usato da molti visitatori: il blocco è sempre su *Mai* e il PIN non c'è.

#### Prova nel programma

Dal menu del tuo nome premi **Blocca ora** (o **Ctrl+Alt+L**) e sblocca con il PIN. Poi apri **Cambia PIN** e guarda cosa chiede.

---

<a id="modulo-percorsi"></a>

## 2. Percorsi di lavoro

*Le tappe per ruolo, dalle basi ai casi particolari: da qui si sceglie cosa studiare.*

<a id="lezione-percorso-segreteria"></a>

### 2.1 Percorso della segreteria

*Agenda, accoglienza, preventivi, incassi e visite di controllo, giorno per giorno.*

Il percorso di chi organizza lo studio: telefono, agenda, accoglienza, preventivi, incassi e visite di controllo. Segui le tappe nell'ordine: ogni tappa rimanda alla lezione che la spiega.

**Per:** segreteria. Nell'ambiente di prova scegli **Segreteria** nel menu in alto.

#### 1. Le basi (primo giorno)

1. [L'interfaccia in un minuto](#lezione-interfaccia) e [La dashboard](#lezione-dashboard).
2. [Trovare un paziente](#lezione-cercare-paziente) e [Registrare un nuovo paziente](#lezione-nuovo-paziente): la registrazione è un tuo compito.
3. [Le viste dell'agenda](#lezione-viste-agenda) e [Fissare un appuntamento](#lezione-nuovo-appuntamento).

#### 2. La giornata tipo

| Momento | Cosa fai | Lezione |
|---|---|---|
| Apertura | dashboard: appuntamenti di oggi, allerte, scadenze e pazienti **da avvisare** (prenotazioni fatte da Giulia al telefono) | [La dashboard](#lezione-dashboard) |
| Mattina | conferme telefoniche: lo stato passa a *Confermato* | [Gestire gli appuntamenti](#lezione-gestire-appuntamenti) |
| Arrivo del paziente | lo segni **Presente**: il medico sa che è in sala | [Dal paziente in sala alla visita](#lezione-inizia-visita) |
| Telefonate | nuovi appuntamenti, spostamenti, annullamenti; dopo ognuno, *Avvisa il paziente* (WhatsApp o e-mail) | [Gestire gli appuntamenti](#lezione-gestire-appuntamenti) |
| Uscita del paziente | preventivo, acconto o fattura | [Preventivi](#lezione-preventivi), [Fatture](#lezione-fatturazione) |
| Pomeriggio | visite di controllo da contattare: telefono, oppure il testo pronto per e-mail o WhatsApp | [Le visite di controllo](#lezione-richiami) |

#### 3. La settimana e il mese

- Preventivi **inviati** senza risposta e preventivi **fatturabili** (lavoro finito, non ancora fatturato): [Preventivi e avanzamento](#lezione-preventivi).
- Documenti da emettere, acconti, note di credito: [Fatture, acconti e storni](#lezione-fatturazione).
- Generazione delle visite di controllo e contatti: [Le visite di controllo](#lezione-richiami).
- Scorte e carichi di magazzino: [Il magazzino](#lezione-magazzino).

#### 4. I casi particolari

- Il paziente non si presenta: [Paziente non presentato](#lezione-paziente-non-presentato).
- Un posto in agenda si libera e il Copilot propone come riempirlo: [Ottimizzazione dell'agenda](#lezione-ottimizzazione-agenda).
- Spostare un appuntamento legato a un piano di cura, o cambiare medico: [Spostare o annullare un appuntamento collegato](#lezione-spostare-appuntamento-collegato).
- L'orario chiesto non è libero, è fuori orario, non è sulla griglia o l'ultimo orario della giornata è indicato: [I vincoli dell'agenda](#lezione-vincoli-agenda).
- Una fattura da correggere: [Fatture, acconti e storni](#lezione-fatturazione).

#### 5. Cosa vede la segreteria, e cosa no

La segreteria organizza lo studio, non legge la cartella clinica.

- **Allerte**: dove il medico vede il dettaglio, tu vedi solo un'icona neutra, **Allerta clinica**, senza dire di cosa si tratta. Se l'ultimo orario della giornata è indicato, il programma dice solo *«Si può prenotare solo l'ultimo orario della giornata (dalle HH:mm).»*: [I vincoli dell'agenda](#lezione-vincoli-agenda).
- **Documenti**: solo **Consenso informato** e **Documento amministrativo**.
- **Niente cartella**: non vedi piani di cura, diario, odontogramma né note.
- **Prenotare dal piano**: nella scheda **Prestazioni da pianificare** il pulsante **Pianifica** fissa un appuntamento per una prestazione ancora da pianificare.
- **Preventivo**: con **Importa dal Piano di Cura** parti senza voci selezionate; scegli le prestazioni una per una oppure usa **Seleziona tutte**.
- **Stati dell'appuntamento**: puoi segnare *Presente*, ma non portare un appuntamento a *In corso* o *Completato*, e non puoi nemmeno toglierlo da questi stati: lo fa il medico in seduta.
- **Avanzamento**: vedi il conteggio, per esempio *2/4 eseguite*, ma non lo segni tu.

Nell'ambiente di prova scegliere *Segreteria* cambia l'interfaccia, non i permessi: [Medico, segreteria o amministratore](#lezione-punto-di-vista).

L'**assistente alla poltrona** ha ancora meno: vede solo la seduta in corso, con le prestazioni previste e le allerte, e non può scrivere nulla.

#### 6. Il Copilot come aiuto

Per te il Copilot è **amministrativo**: trova orari liberi, sposta appuntamenti (con conferma), dice chi contattare. Non dà indicazioni cliniche. [Chiedere al Copilot](#lezione-copilot).

#### Prova nel programma

Scegli **Segreteria** nel menu in alto, apri la dashboard e segui la tabella della giornata tipo dall'inizio alla fine.

<a id="lezione-percorso-medico"></a>

### 2.2 Percorso del medico

*Dalla prima visita alla fine della cura, con le sedute e i loro casi particolari.*

Il percorso del medico (dentista, chirurgo, ortodontista): dalla prima visita alla fine della cura, con le sedute e i loro casi particolari.

**Per:** medici. Nell'ambiente di prova sei la dottoressa Ferretti (dentista); per gli altri ruoli scegli il collega nel menu in alto.

#### 1. Le basi

1. [L'interfaccia](#lezione-interfaccia), [La dashboard](#lezione-dashboard), [Medico, segreteria o amministratore](#lezione-punto-di-vista).
2. [La scheda paziente](#lezione-scheda-paziente) e [L'anamnesi e le allerte](#lezione-anamnesi).

#### 2. Il ciclo di una cura

| Tappa | Cosa fai | Lezione |
|---|---|---|
| Prima visita | anamnesi, odontogramma (vista anatomica o schematica), radiografie | [L'odontogramma](#lezione-odontogramma), [Analisi AI delle radiografie](#lezione-analisi-ai-radiografie) |
| Parodontale | rivedi e confermi gli esami parodontali preparati dall'igienista, o li fai tu; la classificazione la scegli tu | [La cartella parodontale](#lezione-cartella-parodontale) |
| Diagnosi | diagnosi e prescrizioni | [Diagnosi, prescrizioni e documenti](#lezione-diagnosi-prescrizioni-documenti) |
| Piano | dal dente al piano di cura | [Genera piano di cura](#lezione-genera-piano), [Il piano di cura](#lezione-piano-di-cura) |
| Preventivo | la segreteria lo prepara dal piano; tu lo verifichi | [Preventivi e avanzamento](#lezione-preventivi) |
| Sedute | prenoti dal piano, esegui, registri | [Fissare un appuntamento](#lezione-nuovo-appuntamento), [La scheda di seduta](#lezione-scheda-seduta) |
| Controllo | cosa è cambiato visita dopo visita | [Lo storico degli episodi](#lezione-storico-episodi) |

#### 3. La giornata in poltrona

1. Apri l'agenda o la dashboard: le **allerte** dei pazienti di oggi sono in evidenza.
2. Paziente *Presente* in sala → apri la **scheda di seduta** → **Inizia visita**: [Dal paziente in sala alla visita in corso](#lezione-inizia-visita).
3. A fine visita registra gli esiti e chiudi la seduta: [La scheda di seduta](#lezione-scheda-seduta).
4. Le sedute rimaste da registrare le trovi in **Già trascorsi oggi**.

#### 4. I casi particolari delle sedute

- La prestazione prevista non si fa: [Prestazione rinviata o non eseguita](#lezione-prestazione-rinviata).
- Fai qualcosa che non era previsto, o registri la seduta di un collega: [Seduta fuori programma](#lezione-seduta-fuori-programma).
- Hai dimenticato di iniziare la visita o di registrare la seduta: [Seduta dimenticata o già chiusa](#lezione-seduta-dimenticata).
- Il paziente non è venuto: [Paziente non presentato](#lezione-paziente-non-presentato).
- Un posto in agenda si libera e il Copilot propone come riempirlo; la casella «Non spostare» la metti tu: [Ottimizzazione dell'agenda](#lezione-ottimizzazione-agenda).
- L'appuntamento va spostato ma è legato al piano: [Spostare o annullare un appuntamento collegato](#lezione-spostare-appuntamento-collegato).
- Paziente con anamnesi severa, conflitti d'orario: [I vincoli dell'agenda](#lezione-vincoli-agenda). Per il paziente con una voce severa attiva nell'anamnesi il programma indica l'ultimo orario della giornata, così la sanificazione dopo la visita non ritarda gli altri pazienti.

#### 5. Il Copilot clinico

Per te il Copilot legge anche anamnesi, odontogramma e piani, e prepara scritture cliniche da confermare: [Copilot clinico](#lezione-copilot-clinico) e [Cosa fa il Copilot e cosa no](#lezione-copilot-limiti).

#### 6. Le tue impostazioni

In **Impostazioni** trovi le tue schede personali; dove non imposti nulla valgono quelle dello studio:

- **Le mie tariffe** — prezzi tuoi diversi dal listino, se lo studio fattura a nome dei medici: [Le tariffe del medico](#lezione-tariffe-medico);
- **Le mie visite di controllo** — intervalli e testo del promemoria per i pazienti la cui ultima visita è stata con te;
- **La mia fatturazione** — metodo di pagamento, scadenza, prefisso e IBAN delle parcelle a tuo nome;
- **Il mio calendario** — i giorni e le ore in cui sei in sede e le assenze: [Calendario delle presenze](#lezione-calendario-presenze).

#### Prova nel programma

Apri la scheda di *Alessandro Neri*: guarda l'odontogramma, genera un piano di cura e prenota la prima prestazione. È il ciclo della cura in tre gesti.

<a id="lezione-percorso-igienista"></a>

### 2.3 Percorso dell'igienista

*Sedute di igiene, mantenimento, visite di controllo e collaborazione con il medico.*

Il percorso dell'igienista: sedute di igiene e mantenimento, visite di controllo periodiche, collaborazione con il medico.

**Per:** igienisti. Nell'ambiente di prova scegli **Gentili Michele — Igienista** nel menu in alto.

#### 1. Le basi

1. [L'interfaccia](#lezione-interfaccia) e [La dashboard](#lezione-dashboard).
2. [La scheda paziente](#lezione-scheda-paziente) e [L'anamnesi e le allerte](#lezione-anamnesi): prima di ogni seduta leggi le allerte (anticoagulanti, cardiopatie, allergie).

#### 2. La seduta di igiene

1. Paziente *Presente* → apri la **scheda di seduta** → **Inizia visita**: [Dal paziente in sala alla visita in corso](#lezione-inizia-visita).
2. Registra l'esito delle prestazioni (igiene professionale, levigatura, fluoroprofilassi) e chiudi: [La scheda di seduta](#lezione-scheda-seduta).
3. Se trovi qualcosa da segnalare al medico (una carie, una lesione), aggiorna l'odontogramma o scrivi nel diario clinico: [L'odontogramma](#lezione-odontogramma), [Diagnosi, prescrizioni e documenti](#lezione-diagnosi-prescrizioni-documenti).
4. Se nella seduta fai il sondaggio parodontale, registralo nella linguetta **Parodontale** e invialo con **Invia al dentista**: lo conferma il dentista. [La cartella parodontale](#lezione-cartella-parodontale).

#### 3. Il mantenimento

- La visita di controllo successiva (sei mesi, di norma): [Le visite di controllo](#lezione-richiami).
- La prenotazione della seduta successiva: [Fissare un appuntamento](#lezione-nuovo-appuntamento).

#### 4. I casi particolari

- [Prestazione rinviata o non eseguita](#lezione-prestazione-rinviata) (per esempio paziente con sanguinamento che richiede il parere del medico).
- [Seduta fuori programma](#lezione-seduta-fuori-programma): una fluoroprofilassi non prevista.
- [Paziente non presentato](#lezione-paziente-non-presentato).
- Un posto in agenda si libera e il Copilot propone come riempirlo: [Ottimizzazione dell'agenda](#lezione-ottimizzazione-agenda).

#### 5. Il Copilot

Per l'igienista il Copilot è **amministrativo**: agenda, visite di controllo, anagrafica. Non legge i dati clinici e non dà indicazioni cliniche: per quelle c'è il medico. [Cosa fa il Copilot e cosa no](#lezione-copilot-limiti).

#### Prova nel programma

Scegli **Gentili Michele — Igienista** nel menu in alto e apri l'agenda: trova la prossima seduta di igiene e apri la sua scheda di seduta.

<a id="lezione-percorso-titolare"></a>

### 2.4 Percorso del titolare

*Avvio dell'account e delle cliniche, configurazione, controllo dell'andamento, cura dei dati.*

Il percorso di chi è responsabile dello studio: avvio, configurazione, controllo dell'andamento e cura dei dati.

**Per:** titolare e amministratore dello studio. Nell'ambiente di prova scegli **il tuo nome — Amministratore** nel menu in alto.

#### Titolare e professionista

Negli studi veri, al primo accesso, il programma chiede al titolare **Sei anche un professionista?**, con tre risposte: **Dentista**, **Igienista** oppure **No, solo amministratore**. La finestra non si chiude senza scegliere e la risposta si dà una volta sola: decide l'accesso alla cartella clinica.

- **Dentista** o **Igienista**: lavori sui pazienti con quella qualifica, compari in agenda e resti amministratore dell'account. Il menu è quello del tuo ruolo, con in più **Amministrazione**; in **Impostazioni** trovi le schede dell'amministratore e, in più, le tue (*Le mie visite di controllo*, *La mia fatturazione*, *Il mio calendario*). Dopo l'accesso parti dalla dashboard.
- **No, solo amministratore**: gestisci agenda, anagrafica, preventivi, fatture, impostazioni e utenti, ma non apri la cartella clinica: per i dati clinici vali come la segreteria. Il menu ha Dashboard, Agenda, Pazienti, Preventivi, Fatturazione, Visite di controllo, Magazzino, Prestazioni, Impostazioni e Amministrazione, più l'Academy dove è attiva. Dopo l'accesso parti da **Amministrazione account**.

Finché non hai risposto, la cartella clinica resta chiusa. Nella demo e nell'ambiente di prova la domanda non compare e la persona **Amministratore** resta com'era.

#### 1. Avvio dello studio (una volta)

| Tappa | Cosa fai | Lezione |
|---|---|---|
| Dati dello studio | ragione sociale, partita IVA, SDI, IBAN, intestazione delle fatture | [Clinica e professionisti](#lezione-impostazioni-studio) |
| Professionisti | medici, igienisti, segreteria, con ruolo e dati di fatturazione | [Clinica e professionisti](#lezione-impostazioni-studio) |
| Agenda | orario di lavoro, giorni, durata dello slot, visibilità dei pazienti | [Agenda e visibilità](#lezione-impostazioni-agenda) |
| Listino | prestazioni, prezzi, durate, effetto sul dente | [Prestazioni e listino](#lezione-prestazioni-listino) |
| Documenti | validità dei preventivi, IVA, pagamenti, visite di controllo | [Preventivi, fatture, visite di controllo e sistema](#lezione-impostazioni-documenti) |
| Copilot | modalità (spento, amministrativo, clinico) e istruzioni | [Copilot e AI](#lezione-impostazioni-ai) |
| Ottimizzazione agenda | se la vuoi, la accendi tu, sede per sede, con le regole per categoria | [Ottimizzazione dell'agenda](#lezione-ottimizzazione-agenda) |

#### 2. Il controllo dell'andamento

- Ogni giorno: [La dashboard](#lezione-dashboard) (occupazione, piani da decidere, preventivi inviati).
- Ogni settimana: preventivi **fatturabili** e non ancora fatturati, visite di controllo scadute: [Preventivi e avanzamento](#lezione-preventivi), [Le visite di controllo](#lezione-richiami).
- Ogni mese: fatture, note di credito, scorte: [Fatture, acconti e storni](#lezione-fatturazione), [Il magazzino](#lezione-magazzino).

#### 3. Cura dei dati e responsabilità

- Chi vede quali pazienti (per medico o condivisi): [Agenda e visibilità](#lezione-impostazioni-agenda).
- **Sicurezza**: ogni consultazione dei dati clinici è scritta nel **registro degli accessi**. In **Impostazioni → Sicurezza** regoli le soglie degli avvisi, leggi gli avvisi del registro e verifichi l'integrità: [Preventivi, fatture, visite di controllo e sistema](#lezione-impostazioni-documenti).
- **Pazienti cancellati**: in **Pazienti**, solo il titolare vede **Pazienti cancellati** e può ripristinare un paziente eliminato con **Ripristina**: [Trovare un paziente](#lezione-cercare-paziente).
- **Note da firmare** (se sei anche un professionista): l'elenco delle tue bozze. Una bozza lasciata ferma a lungo diventa *abbandonata*, e un altro clinico la può annullare dalla scheda del paziente; il titolare che non è un professionista no, perché non apre la cartella clinica: [Diagnosi, prescrizioni e documenti](#lezione-diagnosi-prescrizioni-documenti).
- Il Copilot clinico e la riservatezza delle conversazioni: [Copilot e AI](#lezione-impostazioni-ai), [Cosa fa il Copilot e cosa no](#lezione-copilot-limiti).
- Ambiente di prova, **cliniche dell'account** (si creano solo dalla pagina del titolare), esportazione dei dati e chiusura dell'account: [Ambiente di prova e amministrazione dell'account](#lezione-ambiente-prova-studio).

#### 4. Conoscere il lavoro degli altri

Il titolare risponde di tutto lo studio: conviene conoscere anche i percorsi di [segreteria](#lezione-percorso-segreteria), [medico](#lezione-percorso-medico) e [igienista](#lezione-percorso-igienista).

#### Prova nel programma

Scegli **Amministratore** nel menu in alto, apri **Impostazioni → Agenda** e controlla orario di lavoro e durata dello slot: tutta l'agenda segue questi due valori.

<a id="lezione-percorso-paziente"></a>

### 2.5 Il viaggio del paziente

*Dal primo contatto alla visita di controllo: chi fa cosa, e dove.*

Il viaggio del paziente nello studio, dal primo contatto alla fine della cura e al controllo successivo. È il filo che lega il lavoro di tutti i ruoli: per ogni tappa, chi la fa e dove.

**Per:** tutti. Utile soprattutto per capire come il lavoro di uno diventa il punto di partenza dell'altro.

#### Le tappe

| # | Tappa | Chi | Dove |
|---|---|---|---|
| 1 | Primo contatto e registrazione | segreteria | [Registrare un nuovo paziente](#lezione-nuovo-paziente) |
| 2 | Prima visita fissata | segreteria | [Fissare un appuntamento](#lezione-nuovo-appuntamento) |
| 3 | Conferma e arrivo (*Confermato*, *Presente*) | segreteria | [Gestire gli appuntamenti](#lezione-gestire-appuntamenti) |
| 4 | Anamnesi | medico | [L'anamnesi e le allerte](#lezione-anamnesi) |
| 5 | Visita: odontogramma, radiografie | medico | [L'odontogramma](#lezione-odontogramma), [Analisi AI delle radiografie](#lezione-analisi-ai-radiografie) |
| 6 | Piano di cura | medico | [Genera piano di cura](#lezione-genera-piano) |
| 7 | Preventivo e accettazione | segreteria | [Preventivi e avanzamento](#lezione-preventivi) |
| 8 | Sedute di cura, prenotate dal piano | segreteria e medico | [Il piano di cura](#lezione-piano-di-cura), [La scheda di seduta](#lezione-scheda-seduta) |
| 9 | Acconti e fattura finale | segreteria | [Fatture, acconti e storni](#lezione-fatturazione) |
| 10 | Visita di controllo | segreteria, igienista | [Le visite di controllo](#lezione-richiami) |

#### Cosa tiene insieme le tappe

- Il **piano di cura** collega preventivo, appuntamenti e sedute: ogni prestazione sa se è da pianificare, con appuntamento fissato, completata, in sospeso o annullata.
- Le **allerte** dell'anamnesi seguono il paziente in dashboard, agenda e scheda di seduta.
- Lo **storico degli episodi** fotografa il paziente prima e dopo ogni visita.

#### Dove il viaggio si interrompe

Un paziente che non si presenta, una prestazione rinviata, un appuntamento da spostare: sono i casi del modulo **Sedute: casi particolari**, a partire da [Paziente non presentato](#lezione-paziente-non-presentato).

#### Prova nel programma

Segui *Luca Romano*: scheda paziente, piano di cura, preventivo, appuntamenti. Ritrovi le tappe 4-9 di questa tabella.

---

<a id="modulo-pazienti"></a>

## 3. Pazienti

*Trovare, registrare e conoscere un paziente, anamnesi compresa.*

<a id="lezione-cercare-paziente"></a>

### 3.1 Trovare un paziente

*Ricerca, pazienti archiviati o eliminati e cosa dice ogni riga dell'elenco.*

![L'elenco dei pazienti.](img/academy/04-segreteria-pazienti.png)

*L'elenco dei pazienti.*

La sezione **Pazienti** è l'elenco di tutte le persone seguite dallo studio.

**Per:** tutti.

#### Come si cerca

Scrivi nome o cognome nella barra in alto: l'elenco si aggiorna mentre digiti. Puoi cercare anche per **codice fiscale**, scritto per intero: è cifrato nel database, e la ricerca lo confronta in modo esatto.

L'elenco mostra i pazienti in uso. Spunta **Mostra archiviati** per vedere anche quelli archiviati, segnati con l'etichetta **Archiviato**; un paziente archiviato si trova comunque con la ricerca. Per riportarlo nell'elenco usa l'icona **Riattiva paziente** sulla sua scheda nell'elenco.

#### Archiviare o eliminare

Per più pazienti insieme spunta la **casella** in alto a destra di ogni scheda e usa **Archivia selezionati**: il programma chiede conferma nella stessa pagina. Con **Mostra archiviati** attivo le caselle servono a **Ripristina selezionati**. Archiviati e cancellati restano due cose distinte.

- L'icona **Archivia paziente** toglie il paziente dall'elenco senza perdere nulla;
- L'icona **Elimina paziente** è la cancellazione logica: il paziente sparisce da elenchi, agenda e visite di controllo, ma resta registrato e il titolare può ripristinarlo; i dati clinici già cancellati prima restano cancellati. Se il paziente ha dati clinici, solo un clinico può eliminarlo, anche il titolare se è un professionista (la segreteria e il titolare che non lo è no), e serve un motivo. Se il paziente ha appuntamenti futuri, il programma non lo elimina: prima vanno **cancellati**, spostarli non basta.

Solo il **titolare** vede **Pazienti cancellati**, l'elenco dei pazienti eliminati, con **Ripristina** per riportarli negli elenchi.

#### Cosa dice ogni scheda

Iniziali o foto, nome, età e città, telefono e codice fiscale, con il numero di visite e di piani. Un clic apre la **scheda paziente**, il punto di partenza di quasi tutto il lavoro clinico.

#### Prova nel programma

Apri l'elenco, cerca **Rossi** e apri la scheda di *Marco Rossi*: lo ritroverai in diverse lezioni.

<a id="lezione-nuovo-paziente"></a>

### 3.2 Registrare un nuovo paziente

*I tre passi dell'anagrafica e il codice fiscale.*

Registrare un paziente richiede un minuto, in tre passi.

**Per:** segreteria, amministratore e personale clinico.

#### Prima di cominciare

Di solito registra la **segreteria**, ma possono farlo anche medici e igienisti. Chi registra da un ruolo clinico senza indicare un medico di riferimento lo diventa lui: così il paziente compare nel suo elenco anche quando la sede ha la visibilità «per medico». Il pulsante **+ Nuovo paziente** compare in alto nell'elenco dei pazienti.

#### I tre passi

1. **Dati anagrafici** — per registrare il paziente bastano **cognome, nome e telefono**; data di nascita, sesso e codice fiscale si possono completare dopo (utile alla prima visita, quando i dati non sono ancora tutti a portata di mano). Il codice fiscale, se lo scrivi, viene controllato mentre digiti; per un paziente straniero senza codice italiano c'è l'apposita opzione.
2. **Contatti** — il telefono è obbligatorio; e-mail e indirizzo sono facoltativi.
3. **Dati clinici** — note e le allergie principali. L'anamnesi completa si compila dopo, dalla scheda.

**Avanti** controlla i campi del passo e segnala quelli mancanti o non validi. Premi **Salva** nell'ultimo passo: se manca ancora qualcosa, il programma torna al passo da completare e dice cosa manca.

#### Da sapere

Senza codice fiscale il paziente si registra e si cura normalmente, ma **la fattura non si può emettere**: il programma ti invita a completare l'anagrafica. Anche la modifica dell'anagrafica si salva senza codice fiscale.

Data di nascita e codice fiscale sono **cifrati** nel database, con una chiave diversa per ogni studio: sono i dati personali più delicati dell'anagrafica.

#### Prova nel programma

Registra un paziente inventato (per esempio *Mario Prova*, nato il 1° gennaio 1980) e cercalo nell'elenco. Ricorda: niente dati di pazienti veri.

<a id="lezione-scheda-paziente"></a>

### 3.3 La scheda paziente

*Le schede della cartella e gli appuntamenti del paziente.*

La scheda paziente raccoglie tutto ciò che riguarda una persona, diviso in schede.

**Per:** tutti. Alla segreteria e al titolare che non è un professionista non compaiono le schede cliniche: Cartella Clinica, Storico episodi, Anamnesi, Odontogramma e Parodontale.

#### Le schede

| Scheda | Cosa contiene |
|--------|---------------|
| **Panoramica** | anagrafica, contatti, indicatori clinici e lo storico degli appuntamenti |
| **Cartella Clinica** | il diario clinico, visita per visita |
| **Storico episodi** | la situazione prima e dopo ogni visita (solo ruoli clinici) |
| **Anamnesi** | la storia medica, con le allerte |
| **Odontogramma** | la mappa dei denti |
| **Piani di Cura** | le terapie previste e il loro avanzamento |
| **Visite di controllo**, **Preventivi**, **Documenti** | ciò che il nome dice |

Quando apri un paziente, medici e igienisti (anche il titolare, se è un professionista) partono dalla **Cartella Clinica**; chi non vede le schede cliniche, come la segreteria e il titolare che non è un professionista, dalla **Panoramica**. Se arrivi da un appuntamento si apre la Panoramica, con l'appuntamento evidenziato.

In testa, accanto al nome, compaiono le **allerte** e, quando c'è, l'episodio aperto: *Visita in corso* o *Contatto aperto*.

Chi vede l'anamnesi trova in testa anche le **allergie**, con colore, icona e testo:

- in rosso, **ogni allergia attiva** dell'anamnesi, con la nota del paziente: *Allergia: Clorexidina (orticaria)*. Prima le allergie più gravi. Se la nota è lunga si accorcia con «…» (oltre 40 caratteri; il limite lo cambia il titolare o l'amministratore in Impostazioni → Sistema, e vale sul dispositivo su cui lo salva): per leggerla intera passa col mouse sull'allergia o toccala;
- in ambra, *Anamnesi non compilata*: il paziente non ha ancora un'anamnesi, e le allergie non si conoscono. Va raccolta prima di anestesie e prescrizioni;
- in grigio, *Nessuna allergia registrata*: l'anamnesi c'è, senza allergie. Passa col mouse sulla scritta o toccala per vedere la data dell'anamnesi.

#### Gli appuntamenti del paziente

Nella Panoramica c'è l'elenco degli appuntamenti del paziente, dal più recente, con **+ Nuovo** per fissarne un altro. Da ogni riga:

- **cambi lo stato** dal menu a tendina: *Programmato*, *Confermato*, *Presente* (in sala d'attesa), *In corso* (in poltrona: avvia la visita), *Completato*, *Cancellato*, *Non presentato*;
- **modifichi** data, ora di inizio e fine e poltrona (icona del calendario con la matita);
- **cancelli** l'appuntamento (icona del calendario barrato), dopo una conferma.

Cosa succede in ognuno di questi casi, soprattutto se l'appuntamento è legato a un piano di cura, lo spiegano [Gestire gli appuntamenti](#lezione-gestire-appuntamenti) e il modulo **Sedute: casi particolari**.

#### Prova nel programma

Apri la scheda di *Marco Rossi* e passa da una scheda all'altra. Quante visite ha avuto negli ultimi mesi?

<a id="lezione-anamnesi"></a>

### 3.4 L'anamnesi e le allerte

*Compilare l'anamnesi e far comparire le allerte dove servono.*

L'anamnesi è la storia medica del paziente. In Oravelys è organizzata per categorie (cardiovascolare, allergie, farmaci…) con voci da spuntare.

**Per:** medici e igienisti. La segreteria non vede la scheda Anamnesi, ma le **allerte** le compaiono dove servono (dashboard, agenda).

#### Come si compila

1. Nella scheda **Anamnesi** premi **Modifica anamnesi**.
2. Apri le categorie che ti servono e spunta le voci che valgono per il paziente; per ognuna puoi aggiungere una nota.
3. Indica il gruppo sanguigno e le note generali.
4. Premi **Salva**.

#### Le allerte

Alcune voci sono marcate come **allerta**: allergie (penicillina, lattice, anestetico), anticoagulanti, bifosfonati, diabete, patologie cardiache. Una voce d'allerta non resta chiusa nell'anamnesi: compare in testa alla scheda paziente, nella dashboard, nell'agenda e soprattutto nella **scheda di seduta**, sopra ogni altra cosa. È il modo per non dimenticarla quando conta.

In testa alla scheda paziente compaiono inoltre **tutte** le allergie attive, anche quelle che non sono allerte, ognuna con la sua nota: lo spiega [La scheda paziente](#lezione-scheda-paziente).

#### Da sapere

- Ogni salvataggio conserva la versione precedente: l'anamnesi ha una sua storia.
- Se modifichi l'anamnesi quando per il paziente non c'è una visita in corso, il programma ti chiede se aprire un episodio. Lo vedrai nella lezione sullo storico degli episodi.

#### Prova nel programma

Apri l'anamnesi di *Marco Rossi*, aggiungi un'allergia al lattice e salva. Poi guarda la testata della scheda: l'allerta è lì.

---

<a id="modulo-agenda-e-seduta"></a>

## 4. Agenda e seduta

*Dalla prenotazione alla registrazione di ciò che è stato fatto in poltrona.*

<a id="lezione-viste-agenda"></a>

### 4.1 Le viste dell'agenda

*Prossimi, giorno, settimana, mese; stati, filtri e griglia degli slot.*

![La vista Giorno: una colonna per poltrona, i pulsanti per scegliere le poltrone mostrate, una riga tratteggiata per ogni slot.](img/academy/03-segreteria-agenda.png)

*La vista Giorno: una colonna per poltrona, i pulsanti per scegliere le poltrone mostrate, una riga tratteggiata per ogni slot.*

L'agenda mostra gli appuntamenti della sede in quattro modi, scelti dalla barra in alto.

**Per:** tutti. Il medico e l'igienista vedono i propri appuntamenti; segreteria e amministratore tutta la sede.

#### Le viste

- **Prossimi** — gli appuntamenti da ora in poi, in ordine di orario, con il pulsante **Seduta** per i ruoli clinici. In fondo, **Già trascorsi oggi** raccoglie quelli finiti: è il posto dove registrare le sedute a fine mattinata.
- **Giorno** — la griglia oraria, una colonna per poltrona. Le ore sono quelle di lavoro della sede e una linea tratteggiata segna ogni **slot** (per esempio ogni 15 minuti). La linea rossa è l'ora attuale. Le poltrone sono quelle attive della clinica, nell'ordine e con i colori dell'anagrafica ([Impostazioni → Anagrafiche → Poltrone](#lezione-impostazioni-studio)). Se non ci stanno tutte, l'agenda scorre in orizzontale e la colonna degli orari resta ferma; con i pulsanti **Poltrone** sopra la griglia scegli quali mostrare (la scelta resta su quel computer o tablet).
- **Settimana** — i giorni della settimana affiancati, con la stessa griglia oraria; un clic sull'intestazione di un giorno lo apre in vista Giorno.
- **Mese** — il calendario con gli appuntamenti di ogni giorno; un clic apre quel giorno.

#### Muoversi

- Le frecce ◀ ▶ spostano avanti e indietro di un giorno, una settimana o un mese, secondo la vista.
- L'icona del calendario apre un selettore di date, con **Oggi** in fondo; quando non sei su oggi compare anche il pulsante **Oggi** accanto alle frecce.
- **+ Appuntamento**, in alto a destra, apre la [prenotazione](#lezione-nuovo-appuntamento).

#### Di chi è l'agenda

In alto il selettore **Medico** sceglie quale agenda guardare, oppure **Tutte le agende** per la panoramica di tutta la sede. Lo trovano la segreteria e il titolare che non è un professionista; medici e igienisti, anche se titolari, lo trovano solo se la visibilità della sede è «condivisa» (partono comunque dalla propria agenda). Con visibilità «per medico» il medico vede soltanto la sua agenda e il selettore non compare. La dashboard del medico mostra i suoi appuntamenti di oggi e domani.

#### Stati e filtri

I pulsanti colorati sotto la barra (**Programmato**, **Confermato**, **Presente**) sono **filtri**: cliccandoli mostri o nascondi gli appuntamenti in quello stato. Nella griglia, invece, ogni blocco ha il **colore della sua poltrona**, così si vede subito dove si lavora:

| Colore del blocco | Appuntamento |
|---|---|
| Quello della poltrona | da fare o in corso: programmato, confermato, presente, in corso |
| Grigio | completato |
| Rosso | cancellato o paziente non presentato |

Lo stato preciso si legge nell'etichetta di ogni appuntamento nella vista **Prossimi** e nella scheda del paziente.

Un ⚠ accanto al nome segnala un'**allerta clinica** del paziente; la segreteria vede solo l'icona neutra *Allerta clinica*, senza dettagli.

#### Da sapere

- L'agenda segue le impostazioni della sede: **orario di lavoro**, **giorni lavorativi** e **durata dello slot** (Impostazioni → Agenda). Cambiandoli cambia la griglia.
- I giorni festivi sono evidenziati: non si possono prenotare.
- Gli appuntamenti non si spostano trascinandoli: si modificano dalla scheda del paziente o con il Copilot. Lo spiega [Gestire gli appuntamenti](#lezione-gestire-appuntamenti).

#### Prova nel programma

Apri l'agenda, passa alla vista **Settimana** e trova il giorno più pieno. Aprilo in vista **Giorno** e guarda dove cadono le linee degli slot.

<a id="lezione-nuovo-appuntamento"></a>

### 4.2 Fissare un appuntamento

*Orari a slot, durata, Proponi orario e prenotazione dal piano.*

![Un nuovo appuntamento: orari a passi di slot e primi orari liberi proposti.](img/academy/35-nuovo-appuntamento.png)

*Un nuovo appuntamento: orari a passi di slot e primi orari liberi proposti.*

Un appuntamento si fissa da **+ Appuntamento** in agenda, da **+ Nuovo** nella scheda del paziente o, meglio ancora, dal piano di cura con l'icona **Pianifica appuntamento** (il calendario con la spunta) accanto alla prestazione. La segreteria parte dalla scheda **Prestazioni da pianificare**.

**Per:** segreteria, medici, igienisti. Un medico prenota per sé: il suo nome è già scelto.

#### I campi

1. **Paziente** — scrivi almeno due lettere del nome o del cognome e scegli dall'elenco.
2. **Prestazione** — facoltativa, ma utile: porta con sé la **durata** e fa partire subito la ricerca del primo orario libero.
3. **Data** e **Ora** — l'ora si sceglie da un elenco a passi di slot (con slot da 15 minuti: 08:00, 08:15, 08:30…), dentro l'orario di lavoro dello studio. Sabati, domeniche e festivi non sono prenotabili.
4. **Durata** — in multipli dello slot (15, 30, 45… minuti). La durata della prestazione viene arrotondata per eccesso: una prestazione da 20 minuti, con slot da 15, occupa 30 minuti.
5. **Medico** (solo i professionisti clinici: dentisti, igienisti, ortodontisti, chirurghi) e **Poltrona**.
6. **Note** — ciò che serve sapere il giorno della visita.

Premi **Conferma Appuntamento**. Il riepilogo a destra mostra paziente, data, ora, durata e poltrona prima di confermare.

Subito dopo si apre **Avvisa il paziente**: WhatsApp (si apre con il messaggio pronto, lo inviate voi), e-mail (parte dal programma), *Non serve avvisarlo* o *Più tardi* (l'avviso resta in Dashboard, *Da avvisare*). Vedi [Gestire gli appuntamenti](#lezione-gestire-appuntamenti).

#### Proponi orario

Il pulsante **Proponi orario** cerca il **primo slot libero** con medico e poltrona disponibili, in base alla durata: oggi solo dopo l'ora attuale, poi nei giorni successivi. Ti propone tre alternative; un clic ne applica una. Resta tutto modificabile a mano.

#### Meglio partire dal piano di cura

Un appuntamento creato con **Pianifica appuntamento** dal dettaglio di un piano di cura (per la segreteria: dalla scheda **Prestazioni da pianificare**) resta **collegato** a quella prestazione: il giorno della visita la ritrovi nella scheda di seduta, pronta da registrare, e nel piano la prestazione risulta *Appuntamento fissato*. Un appuntamento creato dall'agenda non porta con sé la prestazione: nella seduta dovrai aggiungerla a mano.

#### Casi particolari

- **L'orario è occupato** (stesso medico o stessa poltrona), **cade in un festivo**, **è fuori dall'orario di lavoro della sede** (per esempio alle 23:00) o **non è sulla griglia degli slot**: il programma non salva e spiega perché. Vedi [I vincoli dell'agenda](#lezione-vincoli-agenda).
- **Paziente con un'indicazione clinica** per l'ultimo orario: si può prenotare solo l'ultimo orario della giornata, e *Proponi orario* propone solo quello. Alla segreteria il programma dice *«Si può prenotare solo l'ultimo orario della giornata (dalle HH:mm).»*, senza il motivo; il medico vede anche il motivo clinico.

#### Da sapere

Il programma non invia promemoria automatici al paziente: la conferma dell'appuntamento resta un compito della segreteria (stato *Confermato*).

#### Prova nel programma

Fissa un controllo per *Marco Rossi* con **Proponi orario**. Poi apri il piano di cura di *Silvia Conti* (lezione [Il piano di cura](#lezione-piano-di-cura)) e prova **Pianifica appuntamento** su una prestazione da pianificare: confronta le due strade.

<a id="lezione-gestire-appuntamenti"></a>

### 4.3 Gestire gli appuntamenti

*Stati, spostamenti, cancellazioni e cosa succede al piano di cura.*

![La modifica di un appuntamento dalla scheda del paziente.](img/academy/36-modifica-appuntamento.png)

*La modifica di un appuntamento dalla scheda del paziente.*

Un appuntamento cambia stato più volte, a volte si sposta, a volte salta. Questa lezione spiega dove si fa ogni cosa e cosa succede.

**Per:** segreteria soprattutto; anche medici e igienisti.

#### Dove si gestisce

Nella **scheda del paziente**, Panoramica, elenco **Appuntamenti**. Da ogni riga:

- **Stato** — il menu a tendina colorato;
- **Modifica** (icona calendario con matita) — data, ora di inizio, ora di fine, poltrona; poi **Salva**;
- **Cancella** (icona calendario barrato) — chiede conferma;
- **WhatsApp** (icona fumetto) — apre WhatsApp, sull'app o su WhatsApp Web dello studio, con il messaggio già scritto: promemoria per un appuntamento futuro programmato o confermato, avviso di annullamento per uno cancellato. Il messaggio lo inviate voi dal vostro WhatsApp Business; il programma non manda niente da solo. Se il paziente non ha un numero di telefono, il programma lo dice.

#### Avvisa il paziente

Ogni volta che un appuntamento viene **prenotato**, **spostato** (giorno, ora o professionista; non la sola poltrona) o **cancellato**, da te, dal Copilot o da Giulia, il programma prepara l'avviso al paziente. Nel gestionale si apre subito la finestra **Avvisa il paziente**:

- **WhatsApp**: si apre WhatsApp (app o WhatsApp Web dello studio) con il messaggio già scritto, con il nuovo orario e, per uno spostamento, quello di prima; lo inviate voi dal vostro WhatsApp Business;
- **E-mail**: parte dal programma, all'indirizzo del paziente;
- **Non serve avvisarlo**: per esempio se l'hai concordato al telefono con lui;
- **Più tardi**: l'avviso resta nell'elenco **Da avvisare** della [Dashboard](#lezione-dashboard).

Se la poltrona dell'appuntamento ha un **luogo** (*Impostazioni → Anagrafiche → Poltrone*, [Clinica e professionisti](#lezione-impostazioni-studio)), l'e-mail e il messaggio WhatsApp indicano quel luogo (con il nome della clinica tra parentesi); l'indirizzo della poltrona vale se ha la via, altrimenti resta quello della clinica, e telefono e note del luogo compaiono solo se compilati. L'avviso di annullamento riporta soltanto il luogo e l'orario; senza luogo restano i dati della clinica.

Conta solo l'ultimo avviso: se sposti un appuntamento prima di aver comunicato la prenotazione, il paziente riceve la conferma con l'orario nuovo, non due messaggi. Se riporti un appuntamento *Cancellato* a *Programmato* o *Confermato*, il programma prepara l'avviso di prenotazione, che prende il posto di quello di cancellazione; se lo porti direttamente a *Presente*, l'avviso di cancellazione non ancora inviato si chiude da solo.

Modifica e cancellazione non compaiono su un appuntamento già *Cancellato* o *Completato*. Anche il [Copilot](#lezione-copilot) sposta e annulla appuntamenti, sempre con un'anteprima da confermare.

#### Gli stati e il loro significato

| Stato | Chi lo imposta | Significato |
|---|---|---|
| **Programmato** | alla prenotazione | fissato, da confermare |
| **Confermato** | segreteria | il paziente ha confermato |
| **Presente** | segreteria | è arrivato, è in sala d'attesa |
| **In corso** | medico (anche con *Inizia visita*) | è in poltrona: si apre l'episodio della visita |
| **Completato** | medico, chiudendo la seduta | la visita è finita |
| **Cancellato** | segreteria | l'appuntamento non si terrà; riportandolo a *Programmato* il programma ricontrolla medico e poltrona, perché nel frattempo il posto può essere stato occupato, e rifiuta se le sue prestazioni sono già fissate in un altro appuntamento |
| **Non presentato** | segreteria | il paziente non è venuto |

#### Spostare un appuntamento

1. **Modifica** sulla riga.
2. Scegli data, inizio e fine fra gli orari a slot (l'elenco della fine parte dopo l'inizio); cambia la poltrona se serve.
3. **Salva**. Se il nuovo orario si sovrappone a un altro appuntamento dello stesso medico o della stessa poltrona, il programma non salva e lo dice. Valgono gli stessi vincoli della prenotazione: niente sabati, domeniche e festivi, e niente orari fuori dall'orario di lavoro della sede ([I vincoli dell'agenda](#lezione-vincoli-agenda)).

Un appuntamento vecchio con un orario fuori griglia (per esempio 10:10) si può modificare lasciando invariato l'orario: lo ritrovi in elenco così com'è.

#### Cosa succede al piano di cura

| Cosa fai | La prestazione collegata nel piano |
|---|---|
| sposti l'appuntamento | resta *Appuntamento fissato*, con la nuova data |
| **cancelli** l'appuntamento | torna *da pianificare*: va riprenotata |
| segni **Non presentato** | diventa **In sospeso**: decidi tu se riprogrammarla o toglierla |
| chiudi la seduta senza esito | diventa **In sospeso** |

I dettagli sono in [Spostare o annullare un appuntamento collegato](#lezione-spostare-appuntamento-collegato) e [Paziente non presentato](#lezione-paziente-non-presentato).

#### Prova nel programma

Apri la scheda di *Marco Rossi*, sposta il suo prossimo appuntamento di mezz'ora con **Modifica**, poi segna **Confermato** quello successivo.

<a id="lezione-inizia-visita"></a>

### 4.4 Dal paziente in sala alla visita in corso

*Presente, In corso, Inizia visita e la fotografia d'ingresso.*

![La vista Prossimi con gli appuntamenti già trascorsi oggi.](img/academy/08-medico-agenda-trascorsi.png)

*La vista Prossimi con gli appuntamenti già trascorsi oggi.*

Fra l'arrivo del paziente e la fine della visita l'appuntamento attraversa pochi stati, e ognuno ha un significato preciso.

**Per:** medici e igienisti per la visita; la segreteria segna *Presente*.

#### Gli stati del giorno

- **Confermato** — il paziente ha confermato l'appuntamento.
- **Presente** — è arrivato, è in sala d'attesa. Lo segna di solito la segreteria.
- **In corso** — è in poltrona: la visita è cominciata.
- **Completato** — la seduta è chiusa.

#### Inizia visita

Quando il paziente si siede, apri la **scheda di seduta** e premi **Inizia visita**, in fondo al passo 1 (oppure porta l'appuntamento a *In corso* dalla scheda paziente). In quel momento il programma **fotografa la situazione d'ingresso**: anamnesi e allerte, diagnosi, terapie, odontogramma, piani aperti. Alla chiusura della seduta fotografa la situazione d'uscita. Le due fotografie formano l'**episodio** della visita, che ritrovi nello storico.

Se ti dimentichi di iniziare la visita non succede nulla di grave: la fotografia d'ingresso viene scattata quando registri la seduta, prima degli esiti, e l'episodio è segnato *ingresso tardivo*.

#### Gli appuntamenti già passati

Nella vista **Prossimi**, in fondo, la sezione **Già trascorsi oggi** raccoglie gli appuntamenti finiti della giornata: è il posto dove registrare le sedute a fine mattinata.

#### Prova nel programma

Apri l'agenda sulla giornata di oggi e trova il primo appuntamento a tuo nome: segna il paziente **Presente**, poi apri la seduta e premi **Inizia visita**.

<a id="lezione-scheda-seduta"></a>

### 4.5 La scheda di seduta

*Registrare gli esiti e chiudere la seduta.*

![Gli esiti di una seduta prima della registrazione.](img/academy/13-scheda-seduta-esiti.png)

*Gli esiti di una seduta prima della registrazione.*

La scheda di seduta è la schermata del medico con il paziente in poltrona: dice **cosa fare oggi** e registra **cosa è stato fatto**.

**Per:** medici e igienisti.

#### Cosa mostra

In alto paziente, data, orario, poltrona e medico e, in evidenza, gli **alert clinici**. Il pulsante **Scheda paziente** apre una sintesi sopra la seduta, senza uscire: allerte e anamnesi, odontogramma attuale (nella vista che hai scelto, anatomica o schematica, con i denti di oggi evidenziati da un **contorno verde petrolio**, i denti decidui, quando ci sono, e il segno **AI** sui reperti dell'analisi AI non ancora confermati), piani di cura aperti, ultime visite. Si chiude con la ✕ o con Esc.

Sotto, la seduta si legge in **tre passi numerati**. Il passo a cui sei arrivato è evidenziato; gli altri restano usabili.

#### 1 · Prima della visita

Le prestazioni previste per oggi, ognuna con dente, superfici, note e l'etichetta del **piano di cura** da cui viene. **Aggiungi prestazione** elenca le prestazioni aperte del paziente **raggruppate per piano** (con «Tutte» per prenderle tutte); toglierne una dalla seduta la lascia nel piano. Quando il paziente è in poltrona premi **Inizia visita**.

#### 2 · Esito

Per ogni prestazione scegli un esito con i tre pulsanti, e una nota se serve:

| Esito | Cosa succede nel piano |
|-------|------------------------|
| **Eseguita** | la prestazione è completata, con data e nome di chi l'ha fatta |
| **Rinviata** | resta aperta, da rifissare |
| **Non eseguita** | resta aperta, con il motivo |

Nessun esito è preselezionato: una prestazione eseguita è una dichiarazione clinica, la fai tu. Un secondo clic sullo stesso esito lo toglie.

#### 3 · Odontogramma

Qui compaiono le prestazioni **eseguite su un dente**. Per ognuna vedi lo stato attuale del dente e la **proposta** del listino (per esempio *carie → otturato*): premi **Applica**, scegli un altro stato, oppure non fare nulla. **Se non fai nulla, il dente resta com'è.** A destra della riga leggi cosa succederà: «Diventerà: …» oppure «Resta invariato».

#### Registrare e chiudere

In fondo alla pagina, sempre visibile, il riepilogo (quante eseguite, rinviate, senza esito) e i due pulsanti:

- **Registra seduta** dichiara gli esiti, dopo un **riepilogo** da leggere prima di confermare. Nel riepilogo c'è la casella **Chiudi anche la seduta**, mai spuntata in partenza: spuntala se hai finito.
- **Chiudi seduta** porta l'appuntamento a *Completato*.

Sono due cose diverse: puoi registrare gli esiti in più momenti e chiudere alla fine.

#### Casi particolari

Prestazioni rinviate, prestazioni non previste, la seduta di un collega, la seduta dimenticata o già chiusa: sono le lezioni del modulo **Sedute: casi particolari**, a partire da [Prestazione rinviata o non eseguita](#lezione-prestazione-rinviata).

#### Prova nel programma

Apri la seduta di *Silvia Conti*. Non ci sono prestazioni previste: aggiungine una dal suo piano di cura, segnala **Eseguita** e registra la seduta. Poi guarda il piano: la prestazione è completata.

<a id="lezione-ottimizzazione-agenda"></a>

### 4.6 Ottimizzazione dell'agenda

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

La accende il **titolare**, da **Impostazioni → Ottimizzazione agenda**. Le scelte cliniche le fa l'odontoiatra responsabile della sede (direttore sanitario): le regole per categoria, i giorni di blocco post-operatorio e i ruoli idonei per le visite di controllo. Il direttore sanitario controlla anche quali voci del catalogo anamnesi valgono «severa». L'ottimizzazione si accende dopo queste scelte. L'ottimizzazione parte **spenta**, **per sede**: ogni sede del tenant ha le sue impostazioni e va accesa una per una. Nessuna regola per categoria parte spuntata, e nemmeno lo spostamento degli appuntamenti; partono spuntate le due caselle di «Cosa può essere proposto per riempire un posto» e il ruolo idoneo Odontoiatra. Nello studio di prova: scegli **Amministratore** nel menu in alto. Nello studio di prova e nell'ambiente di prova l'ottimizzazione è già **accesa**, con regole preimpostate per l'esempio (vedi *Prova tu*).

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

Nella [scheda paziente](#lezione-scheda-paziente), sugli appuntamenti, la casella **Non spostare (ottimizzazione dell'agenda)** esclude quell'appuntamento da ogni proposta.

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
3. Se il paziente accetta, scrivi il codice: *«conferma 1234»*. L'appuntamento viene spostato o prenotato con tutti i controlli di sempre ([I vincoli dell'agenda](#lezione-vincoli-agenda)).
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
4. Scegli la persona **Amministratore** e apri **Impostazioni → Ottimizzazione agenda**: guarda le regole per categoria e i valori consigliati. Tre pazienti con la stessa otturazione di Giorgia Valli non vengono mai proposti, ognuno per un motivo: **Davide Orsini** ha «Non spostare», **Teresa Galli** ha un'anamnesi severa, **Pietro Riva** è stato operato da poco ed è nel blocco post-operatorio.

Da sapere, nella prova:

- l'ottimizzazione non legge le note degli appuntamenti: decidono le caselle e le regole;
- «fine giornata» per i pazienti con anamnesi severa è una regola del programma, non un'indicazione clinica;
- il blocco post-operatorio parte solo quando l'intervento è segnato come eseguito nel piano di cura;
- i tempi preimpostati (48 ore di preavviso, 2 ore di anticipo, 28 giorni di orizzonte, 21 giorni di blocco post-operatorio) sono valori prudenziali del programma, non linee guida cliniche;
- per rifare la prova, o se sono passati più di 10 giorni, usa **Ripristina i dati di esempio**: le date ripartono da oggi;
- non inserire dati di pazienti veri.

Nel tuo studio vero, da titolare: apri **Impostazioni → Ottimizzazione agenda**, leggi la guida a lato, guarda i valori consigliati e fai scegliere al direttore sanitario quali caselle spuntare.

---

<a id="modulo-sedute-casi-particolari"></a>

## 5. Sedute: casi particolari

*Quando le cose non vanno come previsto: assenze, rinvii, spostamenti, dimenticanze, vincoli.*

<a id="lezione-paziente-non-presentato"></a>

### 5.1 Paziente non presentato

*Registrare l'assenza e decidere cosa fare delle prestazioni previste.*

Il paziente non è venuto e non ha avvisato. Va registrato, perché cambia lo stato delle prestazioni previste e la storia del paziente.

**Per:** segreteria; il medico per le decisioni sul piano.

#### Cosa fare

1. Apri la **scheda del paziente**, Panoramica, elenco degli appuntamenti.
2. Nel menu dello stato dell'appuntamento scegli **Non presentato**.

Non cancellarlo: *Cancellato* significa «l'appuntamento non si terrà» (disdetto per tempo), *Non presentato* significa «doveva venire e non è venuto». Sono informazioni diverse, e per lo studio la seconda conta.

#### Cosa succede

- La **scheda di seduta** di quell'appuntamento non accetta più esiti: il paziente non c'era, non c'è niente da dichiarare.
- Le prestazioni del piano collegate all'appuntamento diventano **In sospeso · seduta del …**, e in testa al piano compare l'avviso.
- Dal piano, per ogni prestazione in sospeso, decidi:
  - **Riprogramma** → si apre la prenotazione di una nuova seduta, già collegata alla prestazione;
  - **Togli dal piano** → con un **motivo obbligatorio** (per esempio *il paziente ha rinunciato*).

#### Lo fa il programma, la notte dopo

Se nessuno lo segna, ci pensa il programma: ogni notte gli appuntamenti dei giorni precedenti ancora **Programmati** o **Confermati** passano a **Non presentato**. Restano fuori quelli in cui il paziente è stato segnato *Presente*, la visita è stata avviata o la seduta ha già un esito. Il margine per i ritardi è l'intera giornata: chi arriva tardi lo segni *Presente* come sempre.

Lo stato messo dal programma porta il segno **automatico**. Nella scheda paziente premi **Conferma** se è giusto; se il paziente era venuto, scegli lo stato corretto dal menu. In entrambi i casi il segno sparisce.

Allo stesso modo, quando registri gli esiti di una seduta senza aver premuto *Inizia visita*, l'appuntamento passa da solo a **In corso**.

#### Casi particolari

- **Il paziente arriva in ritardo, dopo che lo hai segnato Non presentato.** Riporta lo stato a *Presente* o *In corso*: la seduta torna registrabile.
- **Ha avvisato all'ultimo momento.** Se l'appuntamento non si terrà, è *Cancellato*: la prestazione torna *Da pianificare* e si riprenota normalmente. Vedi [Spostare o annullare un appuntamento collegato](#lezione-spostare-appuntamento-collegato).
- **Vuoi ricontattarlo.** Crea una visita di controllo o fissa subito il nuovo appuntamento: [Le visite di controllo](#lezione-richiami).

#### Da sapere

Le assenze restano nell'elenco degli appuntamenti del paziente, in arancione: chi lo segue vede subito se è un paziente che salta le visite.

#### Prova nel programma

Apri la scheda di *Marco Rossi*, segna **Non presentato** un appuntamento passato, poi riportalo a *Programmato*.

<a id="lezione-prestazione-rinviata"></a>

### 5.2 Prestazione rinviata o non eseguita

*I tre esiti, le prestazioni in sospeso e quando togliere dal piano.*

![Un piano con prestazioni in sospeso.](img/academy/09-piano-cura-in-sospeso.png)

*Un piano con prestazioni in sospeso.*

In poltrona non sempre si fa quello che era previsto. La scheda di seduta lo registra senza perdere il lavoro da fare.

**Per:** medici e igienisti.

#### I tre esiti

Per ogni prestazione prevista scegli un esito, con una nota se serve:

| Esito | Quando | Cosa resta nel piano |
|---|---|---|
| **Eseguita** | l'hai fatta | completata, con data e nome di chi l'ha eseguita |
| **Rinviata** | la farai in un'altra seduta (tempo, condizioni del paziente) | aperta, da riprogrammare |
| **Non eseguita** | non si è fatta, e vuoi dire perché | aperta, con il motivo |

Nessun esito è preselezionato: un'esecuzione è una dichiarazione clinica, la fai tu.

#### E se non scegli nessun esito?

Se chiudi la seduta lasciando una prestazione senza esito, la prestazione non sparisce: diventa **In sospeso · seduta del …**. Nel piano compare l'avviso, e da lì:

- **Riprogramma** fissa una nuova seduta già collegata;
- **Togli dal piano**, con un motivo obbligatorio, la toglie conservandone la traccia: chi, quando, perché.

#### Casi particolari

- **Una prestazione eseguita è un fatto acquisito.** Una volta registrata come eseguita non si cambia più esito da qui.
- **Il paziente rinuncia a quella cura.** Non usare *Non eseguita* seduta dopo seduta: dal piano usa **Togli dal piano** con il motivo *il paziente ha rinunciato*.
- **La prestazione va sostituita con un'altra** (per esempio un'otturazione diventata devitalizzazione): togli la prima con il motivo *sostituita*, poi aggiungi la nuova al piano.

#### Da sapere

Il preventivo segue l'avanzamento: una prestazione rinviata o non eseguita non conta come eseguita e non rende fatturabile il lavoro.

#### Prova nel programma

Apri la seduta di *Silvia Conti*, aggiungi una prestazione dal piano, scegli **Rinviata** con una nota e registra la seduta. Poi guarda il piano.

<a id="lezione-seduta-fuori-programma"></a>

### 5.3 Seduta fuori programma

*Prestazioni non previste e la seduta di un collega.*

![Una seduta senza prestazioni previste: si aggiungono dal piano.](img/academy/11-scheda-seduta-vuota.png)

*Una seduta senza prestazioni previste: si aggiungono dal piano.*

Due situazioni frequenti: in poltrona fai qualcosa che non era previsto, oppure registri la seduta di un collega.

**Per:** medici e igienisti.

#### Una prestazione non prevista

1. Nella scheda di seduta premi **Aggiungi prestazione**.
2. Scegli fra le prestazioni **aperte nei piani di cura del paziente**, anche di un altro piano. Puoi sceglierne più di una.
3. **Aggiungi**: compaiono fra le prestazioni della seduta, pronte per l'esito.

#### E se la prestazione non è in nessun piano?

La scheda di seduta registra solo prestazioni di un piano: così ogni lavoro eseguito ha un posto nel piano, nel preventivo e nella fattura. Prima aggiungila al piano di cura del paziente (dal dettaglio del piano), poi torna alla seduta e aggiungila. Se il paziente non ha un piano, crealo: anche una sola prestazione basta.

#### La seduta di un collega

Puoi registrare la seduta di un appuntamento di un collega: succede nelle sostituzioni e nelle urgenze. La prestazione risulta **eseguita da chi la registra**, con il suo nome e la data. È questo, e non l'appuntamento, a dire chi ha fatto cosa.

#### Togliere una prestazione dalla seduta

Una prestazione aggiunta per sbaglio si toglie dalla seduta finché non ha un esito: torna al piano com'era.

#### Quando l'esito cambia il dente

Se esegui una prestazione legata a un dente, il programma **propone** il nuovo stato del dente nell'odontogramma (per esempio *carie → otturazione*): **Applica** per accettarlo. Se non lo applichi, l'odontogramma non cambia.

#### Prova nel programma

Apri la seduta di *Silvia Conti*: non ci sono prestazioni previste. Aggiungine una dal suo piano, segnala **Eseguita** e guarda la proposta per l'odontogramma.

<a id="lezione-seduta-dimenticata"></a>

### 5.4 Seduta dimenticata o già chiusa

*Ingresso tardivo, registrazione a fine giornata, seduta da riaprire.*

![Il riepilogo prima di registrare la seduta.](img/academy/14-riepilogo-chiusura.png)

*Il riepilogo prima di registrare la seduta.*

La giornata è piena: capita di non premere *Inizia visita*, di registrare la seduta a fine mattinata o di chiuderla troppo presto. Ecco come rimediare senza perdere niente.

**Per:** medici e igienisti.

#### Non hai premuto Inizia visita

Non succede nulla di grave. Quando registri la seduta, il programma scatta la **fotografia d'ingresso** prima di salvare gli esiti; l'episodio della visita è segnato *ingresso tardivo*. La fotografia d'uscita viene scattata alla chiusura come sempre. Vedi [Lo storico degli episodi](#lezione-storico-episodi).

#### Registri le sedute a fine giornata

Nell'agenda, vista **Prossimi**, la sezione **Già trascorsi oggi** raccoglie gli appuntamenti finiti della giornata: da lì apri ogni seduta con **Seduta** e registri gli esiti. Puoi registrare in più momenti e chiudere alla fine.

#### Hai chiuso la seduta troppo presto

Una seduta **Completata** non accetta altri esiti: il programma lo dice e spiega cosa fare. Se la chiusura è stata un errore:

1. apri la **scheda del paziente**, Panoramica, elenco degli appuntamenti;
2. riporta lo stato dell'appuntamento a **In corso**;
3. torna alla scheda di seduta, registra ciò che mancava e chiudi di nuovo.

#### Hai registrato sulla seduta sbagliata

Un esito *Eseguita* non si cancella dalla seduta: è una dichiarazione clinica. Registra il lavoro sulla seduta in cui è stato davvero eseguito e scrivi una nota nel diario clinico che spieghi l'errore; per correzioni più profonde rivolgiti all'amministratore dello studio.

#### Seduta di un appuntamento annullato o mancato

Sulla seduta di un appuntamento **Cancellato** o **Non presentato** non si registra nulla: non si è svolta. Se in realtà il paziente c'era, correggi prima lo stato dell'appuntamento. Vedi [Paziente non presentato](#lezione-paziente-non-presentato).

#### Prova nel programma

Apri l'agenda in vista **Prossimi** e guarda la sezione **Già trascorsi oggi**: apri la prima seduta e registra un esito senza aver premuto *Inizia visita*.

<a id="lezione-spostare-appuntamento-collegato"></a>

### 5.5 Spostare o annullare un appuntamento collegato

*Cosa succede alle prestazioni del piano, e perché il medico non si cambia.*

Un appuntamento creato dal piano di cura porta con sé le sue prestazioni. Spostarlo, annullarlo o cambiare medico ha conseguenze precise.

**Per:** segreteria e medici.

#### Spostare

Dalla **scheda del paziente**, **Modifica** sulla riga dell'appuntamento: nuova data, inizio, fine, poltrona. Le prestazioni restano collegate e nel piano risultano *Appuntamento fissato* con la nuova data. Si può fare anche con il [Copilot](#lezione-copilot): *«Sposta l'appuntamento di Marco Rossi a giovedì alle 10»*; il Copilot mostra un'anteprima e salva solo dopo la tua conferma.

#### Annullare

**Cancella** sulla riga (o scegli *Cancellato* nello stato). Le prestazioni collegate tornano **Da pianificare**: nel piano compare di nuovo l'icona **Pianifica appuntamento** per fissare una nuova seduta. Niente si perde, niente resta «fissato» per finta.

#### Cambiare medico

- Dalla scheda del paziente la modifica non cambia il medico: si cambia con il Copilot (*«sposta l'appuntamento a giovedì alle 10 con il dottor Marchetti»*).
- **Non si può cambiare medico** a un appuntamento legato a un piano di cura o a un preventivo: il piano è del medico che lo segue. Il programma lo dice e propone di spostarlo mantenendo lo stesso medico.
- Un medico, dal Copilot, sposta i propri appuntamenti ma non li riassegna ad altri.

#### Spostare quando l'orario non va bene

Se il nuovo orario si sovrappone a un altro appuntamento, cade in un giorno festivo o non lavorativo, o non è sulla griglia degli slot, lo spostamento non avviene. Il Copilot in questi casi propone poltrone o orari liberi. Vedi [I vincoli dell'agenda](#lezione-vincoli-agenda).

#### Riepilogo

| Cosa fai | Prestazioni collegate |
|---|---|
| sposti | restano *Appuntamento fissato* |
| annulli | tornano *Da pianificare* |
| riporti un annullato a *Programmato* | tornano *Appuntamento fissato*; se nel frattempo le hai fissate in un altro appuntamento, il programma rifiuta e dice dove |
| segni Non presentato | diventano *In sospeso* |
| cambi medico | non consentito se legato a piano o preventivo |

#### Prova nel programma

Apri il piano di *Silvia Conti*, fissa una seduta con **Pianifica appuntamento**, poi cancellala dalla scheda del paziente e torna al piano: la prestazione è di nuovo *Da pianificare*.

<a id="lezione-vincoli-agenda"></a>

### 5.6 I vincoli dell'agenda

*Festivi, orari, griglia degli slot, conflitti, ultimo orario della giornata.*

Il programma rifiuta alcuni appuntamenti, e lo dice con un messaggio chiaro. Conoscere i vincoli evita sorprese al telefono.

**Per:** segreteria e medici.

#### I vincoli

| Vincolo | Cosa succede | Cosa fare |
|---|---|---|
| **Sabato, domenica, festivo** | non si prenota e non ci si sposta | scegli un giorno lavorativo |
| **Giorno non lavorativo** dello studio | *Proponi orario* e il Copilot lo saltano | Impostazioni → Agenda, giorni lavorativi |
| **Fuori orario** di lavoro | l'orario non compare nell'elenco; un orario fuori (per esempio alle 23:00) è rifiutato, con l'orario della sede | Impostazioni → Agenda, orario di lavoro |
| **Fuori dalla griglia degli slot** (per esempio 14:10 con slot da 15 minuti) | rifiutato, con i due slot più vicini (14:00 o 14:15) | scegli uno slot |
| **Stesso medico** già occupato | rifiutato | altro orario o altro medico |
| **Stessa poltrona** già occupata | rifiutato | altra poltrona: il Copilot elenca quelle libere |
| **Agenda di un collega**, con visibilità «per medico» | medici e igienisti prenotano e spostano solo nella propria agenda | chiedi alla segreteria |
| **Ultimo orario della giornata** indicato per il paziente | si può prenotare solo l'ultimo orario della giornata | *Proponi orario* propone solo quello |

#### L'ultimo orario della giornata

Per alcuni pazienti l'anamnesi porta un'**indicazione clinica** che chiede di fissare la visita a fine giornata. Il programma mostra il vincolo con questo messaggio: *«Si può prenotare solo l'ultimo orario della giornata (dalle HH:mm).»* La segreteria vede solo questo messaggio, senza il motivo; il medico vede anche il motivo, nella cartella e nel messaggio. Quando l'indicazione non è più attiva, il vincolo sparisce.

#### Il Copilot

Anche il Copilot rispetta gli stessi vincoli. A una richiesta come *«alle 14:10»* risponde proponendo gli slot vicini e chiedendo quale va bene; quando sposta un appuntamento e trova un conflitto, propone gli orari liberi del medico o le poltrone libere. L'assistente telefonica riceve dal programma lo stesso rifiuto, con gli stessi orari da proporre.

#### Prova nel programma

Apri **+ Appuntamento**, scegli un sabato: il programma lo segnala. Poi scegli un giorno feriale e guarda l'elenco degli orari: sono solo quelli della griglia.

---

<a id="modulo-clinica"></a>

## 6. Clinica

*Odontogramma, piani di cura, storico degli episodi, documenti e analisi AI.*

<a id="lezione-odontogramma"></a>

### 6.1 L'odontogramma

*Superfici, condizioni del dente e legenda.*

![L'odontogramma nella vista anatomica, con la legenda sopra il disegno.](img/academy/22-odontogramma.png)

*L'odontogramma nella vista anatomica, con la legenda sopra il disegno.*

L'odontogramma è la mappa dei denti del paziente, in notazione **FDI** (11-18, 21-28, 31-38, 41-48; i decidui con l'apposito interruttore).

**Per:** medici e igienisti.

#### Due gesti

- **Clic su una superficie** (occlusale, mesiale, distale, vestibolare, linguale o palatale) per segnare **carie**, **otturazione** o **sano** su quella superficie. Su incisivi e canini la superficie occlusale si chiama **incisale**.
- **Clic sul pallino** in alto a destra del dente per le condizioni del **dente intero**: corona, mancante, estratto, impianto, **ponte (pilastro)**, **ponte (elemento intermedio)**, **trattamento endodontico**, da estrarre. C'è anche **incluso**, che nella legenda sta fra gli *assenti o non erotti*.

Nella vista anatomica i gesti sono gli stessi: tocchi la superficie nel disegno, oppure il dente fuori dalle superfici, per esempio sulla radice, per il **dente intero**.

Il pannello che si apre scrive dente e superficie per esteso, per esempio *Dente 36 — Distale*. In alto trovi la riga **Superficie**, con un pulsante per ogni superficie e per il dente intero: sul tablet è il modo più sicuro per scegliere quella giusta, e su un dente assente c'è solo **Dente intero**. Le modifiche si vedono subito ma diventano definitive solo con **Salva**.

#### Due viste

Sopra l'odontogramma l'interruttore **Vista: Anatomica | Schematica** cambia il disegno, non i dati. La scelta resta su quel dispositivo; all'inizio vale *Anatomica*.

- **Schematica** — il disegno a quadratini di sempre.
- **Anatomica** — per ogni dente la riga **Vestibolare** (il dente visto dal lato vestibolare, con le radici) e la riga **Occlusale**. Gli anteriori, nella riga occlusale, hanno una forma semplice.

Solo nella vista anatomica trovi anche **Mostra: Stato | Piano di cura**:

- **Stato** è la vista normale, quella in cui si modifica.
- **Piano di cura** contorna a **trattini blu** i denti con voci aperte nei piani; sotto il disegno c'è l'elenco delle voci (prestazione, piano e stato), con **Nell'altra dentatura** e **Senza dente** per le voci che non trovano il dente. In questa modalità il tocco su un dente mostra le sue voci e **non modifica nulla**: per cambiare lo stato torna su *Stato*.

#### La legenda

La legenda sta sopra il disegno. I colori sono divisi in tre famiglie, che contano per il resto del programma:

- **da curare** — carie, da estrarre (nella vista anatomica in rosso: la carie piena sulla superficie, il dente da estrarre con una croce);
- **già curato** — otturazione o restauro, corona, impianto, ponte, trattamento endodontico (nella vista anatomica in azzurro, tranne l'impianto, che è grigio);
- **assente o non erotto** — mancante, estratto (in grigio, con righe oblique e la scritta *assente* o *estratto*), più **incluso**, disegnato spostato dentro l'osso.

Nella vista anatomica l'**impianto** è una vite grigia con la sigla *I*; la **corona** ha il contorno azzurro; il **ponte** ha una barra fra il pilastro e l'elemento intermedio; nel **trattamento endodontico** i canali sono azzurri. Le superfici registrate restano visibili anche su un dente con corona o trattamento endodontico.

Il segno **AI** (puntini ambra e sigla *AI*, in entrambe le viste) indica un reperto proposto dall'intelligenza artificiale che nessun medico ha confermato: **non è una diagnosi**, non ha un colore clinico e non cambia il disegno del dente. Controlla il dente sulla radiografia e alla visita. Se il reperto è sbagliato, modificalo o toglilo e salva: il segno sparisce. Se è giusto, il pulsante «Conferma» non c'è ancora: toglilo e salva, poi registra tu la condizione che hai visto, sul dente e sulle superfici giuste, e salva di nuovo. Da lì è a tuo nome. Se lo togli e lo rimetti senza salvare in mezzo, resta AI. Un reperto AI non conta come stato del dente: **Genera piano di cura** non lo propone e lo elenca fra le *Non proposte*. L'analisi delle radiografie non scrive nell'odontogramma: i reperti AI che vedi sono stati scritti prima di questa versione, da analisi precedenti o nei vecchi dati d'esempio dell'ambiente di prova. Anche se cancelli la radiografia, il reperto resta AI finché non lo registri tu. In questi reperti una lesione periapicale può comparire come «trattamento endodontico» e la carie è sempre sulla superficie vestibolare: fidati della radiografia e della visita, non della condizione scritta.

In calce leggi due note: *Dente senza segni: nessun reperto registrato* e *Disegni illustrativi: radici, canali, gengiva e osso non sono quelli del paziente*. Se non c'è nessuna riga compare *Odontogramma non ancora compilato*.

Il pulsante **Genera piano di cura** parte proprio da qui: propone cure per ciò che è *da curare*, carie e da estrarre, e per due assenze, *mancante* e *incluso*: decidi tu cosa tenere.

#### Da sapere

- Quando in seduta registri come eseguita una prestazione su un dente, il programma **propone** il nuovo stato del dente: non lo cambia da solo.
- Se salvi l'odontogramma mentre per il paziente non c'è una visita in corso, compare una finestra che ti chiede come registrare la modifica (visita, contatto o fuori episodio). Lo vedrai nella lezione sullo storico.

#### Prova nel programma

Apri l'odontogramma di *Elena Mancini*, passa alla vista **Anatomica**, segna una carie sulla superficie occlusale del 36 e salva. Leggi con attenzione la finestra che compare.

<a id="lezione-cartella-parodontale"></a>

### 6.2 La cartella parodontale

*Esame parodontale: immissione rapida, griglia, invio al dentista e conferma.*

La cartella parodontale registra l'esame parodontale del paziente: profondità di sondaggio su sei siti per dente, sanguinamento al sondaggio, recessione gengivale e, se servono, mobilità, forcazioni, placca e suppurazione. Si scrive nella scheda del paziente e lì resta nel tempo.

**Per:** dentisti e igienisti, anche quando sono titolari dello studio. Assistenti, segreteria e titolare che non è un professionista non vedono la linguetta **Parodontale**.

#### Dove si trova

Apri la scheda del paziente e scegli la linguetta **Parodontale**. Vedi l'elenco degli esami già fatti. **Nuovo esame** apre la finestra per crearne uno:

- **Tipo** dell'esame: *Esame iniziale* (prima della terapia), *Rivalutazione dopo terapia*, *Controllo o mantenimento*: il paziente già trattato altrove si registra come «Controllo o mantenimento».
- **Origine**: *rilevato in seduta* (data di oggi, e scegli chi ha sondato) oppure *trascritto* da una cartella di carta o di un altro programma (indichi la data dell'esame originale, chi aveva sondato e, se vuoi, il documento allegato);
- **Quadranti**: *Tutti e quattro* oppure *Solo alcuni* (esame parziale);
- **Note**, se servono.

Se ci sono esami ancora aperti, la finestra te lo dice. Con **Apri l'esame** si parte. Un esame rilevato in seduta è una scrittura clinica: se il paziente non ha una visita in corso, il programma chiede di aprirla.

#### I denti da sondare

All'apertura l'esame copia lo stato dei denti dall'odontogramma. Ogni dente può essere **presente**, **assente**, **impianto** oppure **da dichiarare**. Un dente *da dichiarare* porta un «?»: il programma non sa se in bocca c'è, quindi lo chiede a te. Segnalalo presente, assente o impianto prima di inviare l'esame. Le misure scritte non dichiarano il dente: per i denti da dichiarare che hanno già misure c'è il comando **Dichiara presenti i denti con misure**, che prima li elenca.

Se segni un dente assente solo per questo esame, l'odontogramma **non cambia**: nasce una segnalazione per il dentista, che decide se aggiornarlo.

#### Scrivere i valori: l'immissione rapida

Sotto l'elenco dei denti c'è il campo dell'immissione rapida. Scegli il **Giro** e il **Tratto** (1 vestibolare superiore, 2 palatale superiore, 3 vestibolare inferiore, 4 linguale inferiore) e scrivi.

Il percorso: 1 vestibolare superiore 18 → 28, 2 palatale superiore 28 → 18, 3 vestibolare inferiore 48 → 38, 4 linguale inferiore 38 → 48. In ogni dente i tre valori seguono il verso di marcia: nel tratto 1 sul 16 sono distale, centrale, mesiale; sul 26 mesiale, centrale, distale. Sotto il campo leggi sempre dente e sito attivi.

I giri dell'immissione rapida sono tre: **Sondaggio**, **Sanguinamento** e **Recessione**. Placca, forcazioni e mobilità si segnano invece dalla griglia o dal riquadro del dente (vedi sotto).

Le regole sono poche:

- **un gruppo di tre cifre per dente**, uno per ogni sito (la fila dei denti sopra il campo mostra qual è il dente attivo);
- i gruppi si separano con uno **spazio**, e lo spazio è l'unico modo per passare al dente successivo: due spazi di fila sono un errore, e il programma si ferma lì;
- **Invio** chiude il tratto e salva.

Nel giro del sondaggio:

| Scrivi | Significa |
|---|---|
| **445** | tre siti, 4, 4 e 5 mm |
| **3+24** | 3, 12 e 4 mm: «+» e una cifra da 0 a 5 fanno 10-15 mm |
| **4x5** | sito centrale non sondato (vale anche «/») |
| **xxx** | dente presente, non sondato |
| **\*** oppure **m** | dente assente in bocca |

Nel sanguinamento: **010** (valori 0, 1 o 2), **0** come 000, **x** dente non valutato. Nella recessione: **210** in mm, **2-13** per 2, -1 e 3 (il «-» sta davanti alla cifra), **x** non misurata. Il numero positivo è la recessione: il margine gengivale sta sotto la giunzione amelo-cementizia, verso la radice. Il «-» serve solo quando il margine sta sopra la giunzione. 0 = margine sulla giunzione, e ogni 0 si scrive sito per sito (000). Il segno «·» è un sito ancora vuoto: lo scrive il programma, non si digita.

Se scrivi «\*» o «m» il dente diventa assente per l'esame e compare l'avviso con il pulsante **Annulla**, che lo rimette com'era.

Il programma controlla mentre scrivi: un gruppo sbagliato diventa rosso con il messaggio che dice cosa non va, e la lettura si ferma lì. Il salvataggio è automatico: in basso leggi *Salvato alle* e l'ora.

#### La griglia e il riquadro del dente

Sotto il campo c'è la **griglia**: tutti i denti, arcata per arcata, con sondaggio, sanguinamento, recessione, mobilità e placca, e anche perdita di attacco (calcolata dove la recessione è misurata), forcazioni e suppurazione. La legenda sopra la griglia spiega i segni (sito vuoto, sito non sondato, le soglie in mm usate in questo esame, «S» per la suppurazione, «!» per la perdita di attacco da verificare). Nella griglia ci sono anche i **disegni** dei denti con la profondità di sondaggio: sono **illustrativi**, per vedere a colpo d'occhio dove il sondaggio è più profondo; apri **Come leggere i disegni** per la spiegazione.

Un clic sul dente apre il **riquadro del dente**. Qui puoi:

- cambiare lo stato del dente nell'esame e scrivere una nota;
- segnare mobilità, forcazioni e placca;
- usare **Svuota i valori del dente…**, che prima elenca cosa toglie e chiede conferma.

#### Il riepilogo

Nel pannello a destra (sugli schermi stretti, sotto la griglia) il **Riepilogo** è diviso in sezioni. In cima i **Controlli** dicono cosa manca: quelli che bloccano portano la parola *Blocca*. Fra gli avvisi compaiono anche i siti in cui sondaggio più recessione dà un valore negativo, da verificare, e i denti su cui l'odontogramma non coincide. Poi le sezioni:

- **Esame:** copertura, siti sondati, denti presenti, gli eventuali denti da dichiarare e i giri di misura;
- **Sanguinamento e placca:** sanguinamento al sondaggio, indice di placca, suppurazione;
- **Profondità di sondaggio:** i siti con sondaggio di almeno le due soglie dell'esame (di norma 4 e 6 mm), quanti dei siti della prima soglia sanguinano, il sondaggio massimo;
- **Attacco, forcazioni e mobilità:** perdita di attacco interdentale massima, forcazione massima, mobilità.

Gli impianti hanno un riquadro a parte, in numeri.

#### I dati per la classificazione

In fondo alla pagina, il riquadro **Dati per la classificazione**: **fumo** (con le sigarette al giorno), **diabete** con **HbA1c** e la data dell'esame del sangue. Possono scriverli sia l'igienista sia il medico. Sono facoltativi: finché nessuno li scrive restano «non noto». La perdita ossea radiografica e i denti persi per parodontite li scrive solo il dentista.

Sotto **Fumo** e **Diabete** vedi che cosa dice l'anamnesi in vigore: la voce e la data in cui è stata registrata. Se l'anamnesi non ha la voce leggi «In anamnesi nessuna voce sul fumo» (o di diabete): non vuol dire «mai» né «no», perché l'anamnesi non ha una voce per chi non fuma o non è diabetico.

Il programma non riporta nulla da solo. Il pulsante **Riporta dall'anamnesi** mette nel campo il valore della voce: *Fumatore attivo* → «attuale», *Ex fumatore* → «ex», *Diabete tipo 1*, *tipo 2* o *non specificato* → «sì». Il valore si registra con **Salva i dati**, insieme a chi l'ha riportato, quando e da quale versione dell'anamnesi. Se poi cambi il campo a mano, il dato torna scritto da te. Se nel frattempo l'anamnesi è cambiata, il programma non salva e te lo dice: controlla e riporta di nuovo.

Sigarette al giorno e HbA1c si scrivono sempre a mano: l'anamnesi non le ha. Con «ex» le sigarette al giorno vanno cancellate.

Non si riportano: la sigaretta elettronica, perché la classificazione conta le sigarette; gli antidiabetici senza una voce di diabete (chiedi al paziente perché li assume); *Fumatore attivo* ed *Ex fumatore* segnati insieme (chiarisci con il paziente e aggiorna l'anamnesi). Se la voce è stata registrata dopo la data dell'esame, il programma te lo segnala: riportala solo se valeva già allora. Su un esame già confermato quell'avviso compare sotto il campo, non fra i Controlli.

Se l'esame e l'anamnesi non coincidono, per esempio «mai» nell'esame e *Fumatore attivo* in anamnesi, fra i **Controlli** del riepilogo compare un avviso con i due valori e le date. «Non noto», un campo vuoto o una voce assente non sono differenze. L'avviso non blocca e non corregge nulla: chiarisci con il paziente, poi correggi l'esame o aggiorna l'anamnesi dalla sua scheda. L'esame non cambia mai l'anamnesi.

#### La classificazione

La classificazione (EFP/AAP 2017) la sceglie solo il dentista, a mano: prima la diagnosi principale (salute parodontale, gengivite indotta da placca, parodontite, malattia parodontale necrotizzante, parodontite come manifestazione di malattia sistemica, altra diagnosi); per la parodontite anche stadio, grado ed estensione, ognuno scelto oppure «non determinato»; negli esami di rivalutazione e di controllo anche lo stato (stabile, in remissione, instabile). Il programma non propone e non preseleziona nulla. Si può fare quando si conferma l'esame o anche dopo, con **Scrivi la classificazione**; se non la esprimi, l'esame resta «classificazione non espressa».

#### Dall'igienista al medico

1. L'igienista prepara l'esame e preme **Invia al dentista**, con una nota se vuole. Se ci sono controlli che bloccano (denti da dichiarare, siti senza sondaggio) l'invio non parte e la finestra li elenca. Prima di confermare il dentista può correggere un valore nella griglia: il programma tiene chi l'ha cambiato e il valore di prima, e lo storico si vede in fondo alla pagina. Fino alla conferma l'esame resta *non confermato*. Finché l'esame è in attesa l'igienista può **Ritirarlo**: torna in bozza. Una bozza si può **Scartare**: lo scarto non cancella nulla, l'esame resta in archivio come «scartato».
2. Il medico apre l'esame (ne trova l'elenco nella pagina **Da confermare**: dalla dashboard, il riquadro *Da confermare* ha il collegamento **Vedi l'elenco**) e preme **Conferma l'esame**. È una conferma in due passi.
   - **Passo 1, riepilogo e controlli.** Leggi il riepilogo e la nota dell'igienista. Se ci sono controlli che bloccano (denti da dichiarare, siti senza sondaggio) non si va avanti. Gli altri controlli sono avvisi: sanguinamento non valutato, giri di recessione, forcazioni, placca o mobilità non chiusi, mobilità degli impianti non valutata, fumo o diabete diversi dall'anamnesi. Premi **Ho controllato: avanti**.
   - **Passo 2, classificazione.** Puoi premere **Esprimi ora la classificazione** o lasciarla per dopo. Poi **Conferma l'esame**.
3. Se qualcosa non torna, il medico preme **Restituisci** e scrive il motivo: l'esame torna all'igienista con quel motivo.

Il medico che ha preparato lui stesso l'esame può confermarlo direttamente, senza inviarlo.

Un esame **confermato non si modifica**. Se hai trovato un errore di quel giorno, **Correggi** apre una versione nuova con il motivo: la versione confermata resta valida finché la nuova non è confermata. Se invece le misure sono nuove, si fa un esame nuovo.

#### Confronto e PDF

Quando l'esame è confermato, il riquadro **Confronto** lo mette accanto a un esame precedente (scegli **Esame con cui confrontare**): vedi le variazioni del sondaggio sui denti e gli indici a confronto. Gli indici si mettono accanto solo a pari copertura. **Scarica il PDF** salva l'esame in un file. Il confronto elenca i siti che cambiano di almeno 2 mm, con il segno: +2 = tasca più profonda, −3 = migliorata; prima i peggioramenti, solo sui siti sondati in tutti e due gli esami. Gli impianti stanno in una sezione a parte. Una bozza esce in PDF con la filigrana «Bozza non confermata».

#### I pazienti giovani

Sotto una certa età la cartella parodontale non si apre: il programma scrive «Cartella parodontale dai 12 anni: alla data dell'esame il paziente ne ha ...» e invita a scrivere le misure nelle note della seduta. L'età minima (12 anni) è un parametro del programma.

Per gli adolescenti (fino a 17 anni) la cartella si apre, ma compare l'avviso: «Paziente di ... anni: attorno ai denti in eruzione le tasche possono essere pseudotasche.». Senza data di nascita l'avviso è «Età non nota: data di nascita mancante, controlli per l'età non applicati».

#### Il segno «P» nell'odontogramma

Nell'**odontogramma anatomico** compare una **P** viola sul dente che, nell'**ultimo esame parodontale confermato** che l'ha valutato, ha un sondaggio di almeno 6 mm o una mobilità di grado 2 o più (soglie di sistema, salvate nell'esame). Se l'esame più recente non ha sondato quel dente, la P resta con la data dell'esame precedente, e il titolo lo dice; una mobilità più recente sotto soglia la toglie. Sugli impianti conta il sondaggio di almeno 6 mm o l'impianto segnato mobile. Il segno ha un titolo che dice dove, quanto e di quale esame. Se il dente è assente nell'odontogramma, il segno non c'è. Un esame non confermato non produce nessun segno.

#### Da sapere

- Il **sanguinamento 0-1-2**: 0 = nessun sanguinamento, 1 = presenza di sangue, 2 = sanguinamento abbondante (lo dice anche la legenda della griglia). Nell'indice contano sia l'1 sia il 2.
- I **disegni** dei denti sono illustrativi: non sono la radice del paziente.
- In questa versione non c'è intelligenza artificiale nella cartella parodontale. Misure e classificazione le scrivi tu; il programma fa solo i conti (indici, perdita di attacco), i controlli di completezza e il confronto di fumo e diabete con l'anamnesi, e non propone diagnosi, stadio o grado.
- L'odontogramma non cambia da solo: se il tuo esame mostra differenze, il riepilogo le elenca (**Differenze dall'odontogramma**) e ti porta alla linguetta **Odontogramma**.

#### Prova nel programma

Apri la scheda di *Roberto De Luca* (paziente adulto dei dati d'esempio), linguetta **Parodontale**. Premi **Nuovo esame**: tipo *Esame iniziale*, origine *Rilevato in seduta*, in *Chi ha sondato* scegli te stesso, *Tutti e quattro* i quadranti; poi **Apri l'esame** (se il programma chiede di aprire la visita, aprila). Nel giro **Sondaggio**, tratto **1**, guarda la fila dei denti sopra il campo e scrivi un gruppo per dente, per esempio **445 334 xxx**: sotto il campo controlla dente e sito attivi. Premi Invio e controlla che in basso compaia *Salvato alle…*. Poi premi **Invia al dentista** (se hai il ruolo di medico, **Conferma l'esame**) e leggi i controlli del passo 1: vedrai quali denti sono ancora da dichiarare e quali siti sono senza sondaggio. Per finire chiudi la finestra e premi **Scarta**, con il motivo «prova dell'Academy»: lo scarto non cancella nulla.

<a id="lezione-genera-piano"></a>

### 6.3 Dal dente al piano: «Genera piano di cura»

*Cosa viene proposto, cosa no e perché.*

Dall'odontogramma salvato il programma può **proporre** un piano di cura: tu scegli cosa tenere.

**Per:** medici.

#### Come ragiona

1. Generano una proposta le condizioni **da curare**, carie e da estrarre, e due assenze, mancante e incluso (che nell'odontogramma stanno fra gli *assenti o non erotti*, ma si possono ancora proporre). Corone, ponti, impianti e trattamenti endodontici sono cure già fatte e non vengono riproposte.
2. Le carie di uno stesso dente si raggruppano con le loro superfici: la prestazione proposta (otturazione mono, bi o trifacciale) dipende da quante sono. Le superfici arrivano nel piano e da lì nella scheda di seduta.
3. Una carie su un dente mancante, estratto, da estrarre o sostituito da un impianto o da un elemento di ponte **non** viene proposta: compare fra le **Non proposte**, con il motivo.
4. Se la stessa prestazione è già aperta sullo stesso dente in un altro piano, la riga è **esclusa** e dice in quale piano si trova. Puoi comunque riprenderla con **Aggiungi comunque**.
5. Per ogni dente le tendine offrono solo le prestazioni ammesse: niente otturazioni su un impianto.

Alla fine scegli **Nuovo piano** o **Aggiungi a piano esistente** e confermi.

#### Da sapere

Il funzionamento è lo stesso in entrambe le viste dell'odontogramma, anatomica e schematica: decidi sempre tu cosa tenere. Il pulsante è disattivato se ci sono modifiche non salvate: il piano parte sempre da ciò che è registrato, non da ciò che stai ancora disegnando. Le proposte seguono i **Default per condizione** del listino, che trovi in **Prestazioni**.

I reperti dell'analisi AI non ancora confermati (segno *AI* nell'odontogramma) **non** generano proposte: compaiono fra le **Non proposte**, con il motivo. Se dopo la visita il reperto è giusto, registralo a tuo nome nell'odontogramma (come spiega [L'odontogramma](#lezione-odontogramma)) e genera di nuovo il piano.

#### Prova nel programma

Apri l'odontogramma di *Alessandro Neri*: ha carie su una, due e tre superfici, alcune già in un altro piano, un dente mancante, uno da estrarre, un incluso, un devitalizzato e due corone. Premi **Genera piano di cura** e osserva cosa viene proposto, cosa no e perché.

<a id="lezione-piano-di-cura"></a>

### 6.4 Il piano di cura

*Stati, prestazioni, Pianifica appuntamento e prestazioni in sospeso.*

![Un piano con prestazioni in sospeso.](img/academy/09-piano-cura-in-sospeso.png)

*Un piano con prestazioni in sospeso.*

Il piano di cura è l'elenco delle prestazioni previste per un paziente, con il loro avanzamento.

**Per:** medici; la segreteria vede i piani per prenotare e preparare i preventivi.

#### Il piano

Ogni piano ha uno **stato** (bozza, proposto, accettato, in corso, completato, rifiutato) e una barra che dice quanta parte del lavoro è fatta. Dalla scheda **Piani di Cura** del paziente lo crei, lo rinomini, lo apri.

#### Le prestazioni

Nel dettaglio trovi, per ogni prestazione, dente e superfici, stato (*Da pianificare*, *Completato*, *Annullato*…; una prestazione prenotata mostra data e ora della seduta), professionista e note. L'icona **Pianifica appuntamento** (il calendario con la spunta) crea un appuntamento **collegato** alla prestazione: il giorno della visita la ritrovi nella scheda di seduta.

#### Le prestazioni in sospeso

Se una seduta viene chiusa senza dare un esito a una prestazione, quella non sparisce: diventa **In sospeso · seduta del …**, e in testa al piano compare un avviso. Hai due strade:

- **Riprogramma** — fissi una nuova seduta;
- **Togli dal piano** — con un **motivo obbligatorio** (il paziente ha rinunciato, non più necessaria, sostituita, inserita per errore, o un motivo tuo).

«Togli dal piano» non cancella nulla: la prestazione resta nel piano come annullata, con motivo, data e nome di chi ha deciso. Anche a distanza di anni si ricostruisce perché un lavoro previsto non è stato fatto.

#### Da sapere

Un piano collegato a una fattura emessa non si elimina: si **archivia**. Cancellarlo farebbe sparire il documento fiscale.

#### Prova nel programma

Apri il piano di *Silvia Conti* e prenota una delle prestazioni da fare. Poi torna al piano: la prestazione mostra data e ora della seduta.

<a id="lezione-storico-episodi"></a>

### 6.5 Lo storico degli episodi

*Com'era il paziente prima di una visita, e cosa è cambiato.*

![Un episodio: odontogramma prima e dopo e cambiamenti.](img/academy/21-storico-episodi.png)

*Un episodio: odontogramma prima e dopo e cambiamenti.*

Lo **storico degli episodi** risponde a una domanda che la cartella da sola non sa rispondere: *com'era il paziente prima di quella visita, e cosa è cambiato?*

**Per:** medici e igienisti (la segreteria non vede lo storico).

#### Cos'è un episodio

- **Visita** — si apre quando l'appuntamento passa a *In corso* (con **Inizia visita**) e si chiude con la seduta.
- **Contatto fuori visita** — una telefonata, una radiografia arrivata da fuori, altro. Lo apri tu, con un motivo, e lo chiudi con **Chiudi contatto**; si chiude da solo se nel frattempo inizia una visita.

Per ogni paziente c'è al massimo un episodio aperto.

#### Le due fotografie

All'apertura il programma salva la **situazione d'ingresso** (anamnesi e allerte, diagnosi, terapie, odontogramma, piani aperti); alla chiusura quella **d'uscita**. Le fotografie non si modificano più: una correzione fatta dopo compare nell'episodio successivo e non riscrive il passato.

#### Cosa vedi

- l'elenco degli episodi, filtrabile per visite o contatti, con il numero di cambiamenti;
- per l'episodio scelto, **cosa è cambiato** area per area e l'**odontogramma prima e dopo** nella vista (anatomica o schematica) che hai scelto, affiancati nella schematica e uno sotto l'altro nell'anatomica, che è più larga: compaiono anche i denti decidui, quando ci sono, i denti cambiati hanno un **contorno verde petrolio** e i reperti dell'analisi AI non ancora confermati il segno **AI**;
- il **riepilogo**, una riga per cambiamento (per esempio *36 O, M, D: carie → otturazione*), composto dal programma a partire dai dati;
- **Confronta**, quando gli episodi sono almeno due, per metterne a confronto due qualsiasi.

#### Quando il programma ti chiede di aprire un episodio

Se salvi una modifica clinica senza un episodio aperto, compare una finestra: metti *in corso* la visita di oggi, apri un contatto, oppure **salva fuori episodio** — la modifica sarà segnalata come *cambiata fuori episodio*. Nessuna di queste scelte è automatica.

#### Prova nel programma

Apri lo storico di *Martina Giordano* e seleziona la visita: guarda il 36 prima e dopo, e leggi il riepilogo.

<a id="lezione-diagnosi-prescrizioni-documenti"></a>

### 6.6 Diagnosi, prescrizioni e documenti

*Il diario clinico con firma e integrazioni, le terapie in corso e i documenti del paziente.*

Oltre a odontogramma e piani, la cartella del paziente raccoglie diagnosi, prescrizioni, diario e documenti.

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

Le **diagnosi** registrano cosa hai riscontrato, con il dente quando serve; quelle attive entrano nella fotografia di ogni episodio. Le **prescrizioni** raccolgono farmaco, dosaggio, frequenza e durata: sono le *terapie in corso*, e quelle attive e non scadute entrano anch'esse nella fotografia dell'episodio.

Gli **alert** della scheda di seduta non vengono dalle prescrizioni, ma dall'anamnesi: allergie, terapia anticoagulante o con bisfosfonati, cardiopatia e le voci segnate come gravi. Una terapia che deve comparire fra gli alert va quindi registrata anche nell'anamnesi.

#### I documenti

Nella scheda **Documenti** carichi radiografie, foto, consensi, referti (JPEG, PNG, WebP o PDF, fino a 50 MB) con **Aggiungi documento**. Ogni documento ha un tipo, un titolo, una data dell'esame e, se riguarda un dente, il suo numero. Un documento caricato mentre è aperto un episodio vi resta collegato. Le immagini si aprono in anteprima; gli altri file con **Scarica**.

Su una **Radiografia panoramica** c'è anche **Analisi AI**: lo spiega [Analisi AI delle radiografie](#lezione-analisi-ai-radiografie).

La segreteria vede e carica solo due tipi, **Consenso informato** e **Documento amministrativo**: radiografie, foto, referti e il resto della cartella non sono per lei. Il titolo di un consenso porta il nome della procedura (per esempio *Consenso procedura implantare*), senza dente né diagnosi.

#### Da sapere

Nell'ambiente di prova i documenti di esempio sono **segnaposto** (un PDF e un'immagine sintetica): puoi aprirli, scaricarli e caricarne di tuoi, purché non contengano dati di pazienti veri.

#### Prova nel programma

Apri i documenti di *Marco Rossi*, aprine uno, poi carica un file qualsiasi come *foto clinica*.

<a id="lezione-analisi-ai-radiografie"></a>

### 6.7 Analisi AI delle radiografie

*Lanciare l'analisi di un'ortopanoramica e rivederla da medico.*

Su un'ortopanoramica il programma può cercare con l'intelligenza artificiale le possibili lesioni, dente per dente. È un **aiuto alla lettura**, non una diagnosi: ogni evidenza va verificata dal medico.

**Per:** medici.

#### Come si lancia

1. Nella scheda del paziente apri **Documenti**.
2. Su un documento di tipo **Radiografia panoramica** (un'immagine JPEG, PNG o WebP) premi **Analisi AI**.
3. Nella finestra *Analisi AI ortopanoramica* premi **Analizza con AI**. L'elaborazione richiede di solito meno di un minuto: la finestra si aggiorna da sola.

#### Cosa mostra

- Sull'immagine, un **riquadro colorato** per ogni evidenza, con il numero del dente in notazione FDI.
- Sotto, l'elenco delle **Evidenze rilevate**: dente, tipo di lesione e **affidabilità** in percentuale. Le evidenze meno sicure sono segnate *da verificare*.
- **Schermo intero** per leggere l'immagine nei dettagli.

#### La revisione del medico

Letta l'analisi, il medico preme **Conferma revisione**: l'analisi risulta *Rivista dal medico*, con il suo nome e la data. Le evidenze **non** entrano da sole nell'odontogramma: una carie che riconosci la segni tu, come sempre ([L'odontogramma](#lezione-odontogramma)). Così l'odontogramma contiene solo ciò che un medico ha visto e deciso.

**Rianalizza** (l'icona di aggiornamento) crea una nuova analisi della stessa immagine, senza cancellare la precedente.

#### Casi particolari

- **«Il file della radiografia non è nell'archivio»** — il documento esiste ma il file no (per esempio nei dati d'esempio dell'ambiente di prova): carica di nuovo l'immagine come nuovo documento.
- **«Immagine non leggibile»** — il file non è una radiografia valida o è danneggiato.
- **«Analisi interrotta: rilanciala»** o **servizio non disponibile** — riprova più tardi; se succede di nuovo avvisa l'assistenza.
- **Un PDF** non si analizza: serve l'immagine.

#### Da sapere

- L'analisi gira su un servizio dello studio dedicato alle immagini: la radiografia non viene inviata al Copilot.
- Nell'ambiente di prova le radiografie d'esempio sono segnaposto senza un'immagine vera: per provare l'analisi carica un'ortopanoramica anonima di esempio, mai di un paziente reale.

#### Prova nel programma

Apri i documenti di *Luca Romano*, carica un'ortopanoramica di esempio come **Radiografia panoramica** e lancia **Analizza con AI**.

---

<a id="modulo-amministrazione"></a>

## 7. Amministrazione

*Preventivi, fatture, visite di controllo, magazzino, listino e tariffe.*

<a id="lezione-preventivi"></a>

### 7.1 Preventivi e avanzamento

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

- L'esecuzione si registra nella scheda di seduta, non qui.
- Le righe libere non hanno un'esecuzione e non entrano nel conteggio: un preventivo di 3 righe può dire *1 di 2 eseguite*.
- Il pulsante **Vai all'emissione** compare, nell'elenco e nel dettaglio, con la stessa regola di «Fatturabile», e apre la fatturazione già collegata a quel preventivo.
- «Fatturabile» è un'informazione, non un permesso: al momento dell'emissione il programma ricontrolla.

#### Prova nel programma

Apri il preventivo di *Luca Romano*, guarda l'avanzamento riga per riga e portalo ad *Accettato*.

<a id="lezione-fatturazione"></a>

### 7.2 Fatture, acconti e storni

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

#### A chi è intestata la fattura

Dipende dalla **modalità di fatturazione** scelta dall'amministratore (Impostazioni → Clinica), non da chi emette il documento. In *Nuova Fattura* la riga **Intestata a** la mostra, senza scelta:

- **Studio** (predefinita) — i documenti sono intestati allo studio, con la sua numerazione.
- **Medico** — i documenti sono intestati al medico del preventivo (parcella), con i suoi dati di fatturazione; i preventivi propongono le sue tariffe: [Le tariffe del medico](#lezione-tariffe-medico).

Metodo di pagamento e scadenza proposti nei nuovi documenti si impostano in Impostazioni → Fatturazione.

#### Prova nel programma

Apri la fatturazione, filtra i documenti **Emessi** e aprine uno: prova **Storna con nota di credito** e guarda il risultato nell'elenco.

<a id="lezione-richiami"></a>

### 7.3 Le visite di controllo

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

#### Registrare un contatto

Dal menu della visita di controllo, **Registra contatto**: canale (telefono, e-mail, WhatsApp), esito (risposto, non risponde, messaggio lasciato, confermato, rifiutato) e note. Lo storico dei contatti resta nella visita di controllo: chi chiama dopo di te sa cosa è già stato detto. Passando il mouse su una riga, il pannello a destra mostra lo storico di quella visita di controllo (esito, data e ora, note, chi ha chiamato); un clic sulla riga lo tiene fermo, comodo sul tablet. Dopo il salvataggio il nuovo contatto compare lì e la colonna Contatti mostra il numero e la data dell'ultimo. Il primo contatto porta la visita di controllo da «Da contattare» a «Contattata» da sola; gli altri passaggi (in attesa, confermata, chiusa) li fai tu dal menu della colonna Stato.

Nella stessa finestra c'è il **testo del promemoria** con il nome del paziente già inserito, e tre modi per mandarlo:

- **Invia per e-mail** — parte dal programma, all'indirizzo del paziente; le risposte arrivano all'e-mail dello studio;
- **Apri in WhatsApp** — si apre WhatsApp (app o WhatsApp Web dello studio) con il testo pronto: lo invii tu dal vostro WhatsApp Business;
- **Copia** — per incollarlo dove vuoi.

Con e-mail e WhatsApp il contatto si registra da solo (canale e «messaggio lasciato») e compare nello storico; se l'e-mail non parte, il programma lo dice e non registra niente. Il testo si cambia in [Impostazioni → Visite di controllo](#lezione-impostazioni-documenti).

#### Da sapere

**Genera visite di controllo** crea le visite di controllo per i pazienti senza un controllo recente, con l'intervallo impostato dallo studio (sei mesi, se non è cambiato). Se un paziente ha già una visita di controllo aperta e ha superato anche il secondo intervallo, la visita di controllo diventa *Secondo richiamo* ad alta priorità. Nell'ambiente di prova nessun messaggio parte davvero verso i pazienti: l'e-mail arriva a te, e in WhatsApp scegli tu a chi mandarlo (i numeri dei pazienti sono fittizi).

#### Prova nel programma

Apri le visite di controllo, prendi la prima *da contattare* ad alta priorità e registra una telefonata con esito *messaggio lasciato*.

<a id="lezione-magazzino"></a>

### 7.4 Il magazzino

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

<a id="lezione-prestazioni-listino"></a>

### 7.5 Prestazioni e listino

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

I ruoli decidono anche **chi può eseguire** la prestazione: il programma rifiuta un professionista non abilitato in una voce del piano di cura, in un appuntamento nato dal piano e in una seduta. Anche **spostare una prestazione in un'altra categoria** e **creare una categoria** spettano al titolare e all'amministratore; le altre modifiche al listino restano ai ruoli clinici.

#### Default per condizione

In fondo alla pagina, **Default per condizione** dice al programma quale prestazione proporre per ogni condizione dell'odontogramma, per esempio *carie su una superficie → otturazione monofacciale*, *carie su due superfici → bifacciale*. È la tabella che usa [Genera piano di cura](#lezione-genera-piano). **Ordine** decide quale proposta compare per prima quando ce n'è più d'una.

#### Da sapere

- Cambiare un prezzo vale per i **nuovi** preventivi: quelli già fatti mantengono il prezzo con cui sono nati.
- Un medico può avere **prezzi suoi** diversi dal listino: [Le tariffe del medico](#lezione-tariffe-medico).
- La configurazione di *Lascia sul dente* è clinica: la modificano solo i ruoli clinici e l'amministratore.

#### Prova nel programma

Apri **Prestazioni**, trova *Otturazione composito monofacciale* e guarda cosa lascia sul dente. Poi scorri fino a **Default per condizione**.

<a id="lezione-tariffe-medico"></a>

### 7.6 Le tariffe del medico

*Prezzi personali diversi dal listino, quando si fattura a nome del medico.*

Ogni medico può avere prezzi propri per alcune prestazioni, diversi dal listino dello studio: tipico quando un collaboratore fattura in proprio.

**Per:** medici e igienisti, per le proprie tariffe; l'amministratore.

#### Dove si impostano

Medici e igienisti trovano **Le mie tariffe** in **Impostazioni**, tra le loro schede personali; l'amministratore nella scheda omonima di **Impostazioni**. La pagina elenca le prestazioni attive, per ogni prestazione:

- **Prezzo studio** — quello del listino;
- **Il mio prezzo** — il tuo, se lo imposti.

Scrivi il tuo prezzo e salva la riga. **Lascia vuoto** per usare il prezzo del listino: svuotare il campo e salvare toglie la tua tariffa.

#### Come vengono usate

Solo con la **fatturazione intestata al medico** (Impostazioni → Clinica, modalità *Medico*): aggiungendo una prestazione a un tuo preventivo, il prezzo proposto è **il tuo**, se ne hai uno, altrimenti quello del listino. Resta modificabile riga per riga.

Con la fatturazione intestata allo **studio** (la modalità predefinita) i preventivi usano sempre il listino, e le tariffe personali non hanno effetto.

#### Da sapere

- Se lo studio fattura a proprio nome, la pagina lo ricorda in alto: le tariffe restano salvate, ma i preventivi usano il listino.
- Ogni cambio di tariffa crea una nuova versione e chiude la precedente: i preventivi già fatti non cambiano, e resta la storia dei prezzi.
- La modalità di fatturazione la sceglie l'amministratore: [Clinica e professionisti](#lezione-impostazioni-studio).

#### Prova nel programma

Apri **Impostazioni → Le mie tariffe**, metti un prezzo tuo a una prestazione e salva. Poi svuotalo e salva di nuovo: torna il prezzo del listino.

---

<a id="modulo-copilot"></a>

## 8. Copilot AI

*L'assistente che legge i dati dello studio: modalità, domande, conferme e limiti.*

<a id="lezione-copilot"></a>

### 8.1 Chiedere al Copilot

*Modalità amministrativa e clinica, domande, anteprime e suggerimenti.*

Il **Copilot AI** è l'assistente dello studio: legge i dati di Oravelys e risponde in linguaggio naturale. Prepara anche le modifiche, ma le salva solo dopo la tua conferma.

**Per:** segreteria, medici, igienisti (menu **Copilot AI**).

#### Le due modalità

| Modalità | Per chi | Cosa legge |
|---|---|---|
| **Amministrativa** | segreteria, igienisti; tutti, se lo studio non ha attivato il clinico | agenda, anagrafica (senza dati sanitari), preventivi, fatture, visite di controllo, magazzino |
| **Clinica** | medici (dentista, ortodontista, chirurgo), se lo studio l'ha attivata | in più anamnesi, allerte, odontogramma, diagnosi, prescrizioni, piani di cura |

Il messaggio di apertura dice in quale modalità sei. Nell'ambiente di prova la modalità segue la persona scelta nel menu in alto. La modalità clinica ha una sua lezione: [Copilot clinico](#lezione-copilot-clinico).

#### Cosa chiedergli

- *Quali appuntamenti ho domani?*
- *Trova il primo orario libero per un'igiene con Gentili la prossima settimana.*
- *Quali pazienti sono in attesa di una visita di controllo?*
- *Sposta l'appuntamento di Silvia Conti a giovedì alle 10.*
- *Prepara un preventivo per Marco Rossi con una igiene professionale.*

Sotto la casella di scrittura ci sono domande già pronte.

#### Quando deve cambiare qualcosa

Se la richiesta comporta una modifica (creare, spostare o annullare un appuntamento, un preventivo, una visita di controllo), il Copilot **non la fa da solo**: mostra un'**anteprima** di cosa farà e aspetta la tua conferma (*«sì, conferma»*). Se l'orario chiesto è occupato o fuori dagli slot, propone le alternative invece dell'anteprima.

Vale la visibilità della sede: con «per medico» un medico o un igienista chiede, sposta e prenota solo nella propria agenda, e se chiedi quella di un collega il Copilot te lo dice; con «condivisa» la mostra, con il nome del collega.

Dopo aver prenotato, spostato o annullato un appuntamento, la risposta porta il pulsante **Avvisa** con il nome del paziente: apre la finestra [Avvisa il paziente](#lezione-gestire-appuntamenti) (WhatsApp, e-mail o «non serve»). Se non lo usi, l'avviso resta nella Dashboard.

#### Suggerimenti e cronologia

- Ogni mattina il Copilot prepara **suggerimenti** (per esempio le visite di controllo scadute da contattare): li trovi in alto nella pagina, e puoi usarli o scartarli.
- **Nuova chat** ricomincia da capo; **Cronologia** riapre le conversazioni precedenti.

#### Prova nel programma

Apri il Copilot e chiedigli quali appuntamenti hai domani. Poi chiedigli di spostarne uno e leggi l'anteprima prima di confermare.

<a id="lezione-copilot-clinico"></a>

### 8.2 Copilot clinico

*Interrogare la cartella in linguaggio naturale, da medico.*

![Il Copilot clinico: appuntamenti di oggi con le allerte di ogni paziente.](img/academy/34-copilot-clinico.png)

*Il Copilot clinico: appuntamenti di oggi con le allerte di ogni paziente.*

Con il Copilot clinico il medico interroga la cartella in linguaggio naturale: allerte, anamnesi, odontogramma, piani. È un **supporto alla decisione**: diagnosi e scelte restano del medico.

**Per:** medici (dentista, ortodontista, chirurgo). L'igienista e la segreteria usano il Copilot amministrativo.

#### Quando è disponibile

Servono tre condizioni insieme:

1. il **titolare** ha scelto la modalità **Clinico** in Impostazioni → AI ([Copilot e AI](#lezione-impostazioni-ai));
2. la funzione è attiva nell'installazione;
3. chi scrive è un **medico**.

Se manca una delle tre il Copilot resta amministrativo, e il messaggio di apertura lo dice. Lo studio di prova nasce in modalità clinica; se l'installazione non ha attivato la funzione, anche lì il Copilot resta amministrativo.

#### Cosa chiedergli

- *Quali appuntamenti ho oggi? Segnalami le allerte cliniche.*
- *Riassumimi anamnesi, diagnosi aperte e piano di cura di Luca Romano.*
- *Quali denti di Alessandro Neri hanno carie in odontogramma?*
- *Luca Romano prende anticoagulanti e deve fare un impianto sul 36: cosa devo verificare prima?*

Le risposte citano i dati della cartella. Quando un dato manca (per esempio il nome dell'anticoagulante) il Copilot lo dice e lo chiede, invece di inventarlo.

#### Scritture cliniche

Il Copilot clinico può **preparare** una diagnosi, una prescrizione, una nota di diario o una bozza di preventivo dalle carie dell'odontogramma. Come ogni scrittura, è un'**anteprima** da confermare. Una nota di diario preparata dal Copilot nasce sempre come **bozza**: la firma resta tua ([Bozza, firma, integrazioni](#lezione-diagnosi-prescrizioni-documenti)). Non segna prestazioni come eseguite e non cambia l'odontogramma: quello si fa nella [scheda di seduta](#lezione-scheda-seduta).

#### Casi particolari

- **Chiedi un consiglio clinico come segreteria o igienista.** Il Copilot amministrativo non dà indicazioni cliniche, nemmeno generiche: rimanda al medico e propone, per esempio, di fissare un consulto.
- **Il primo messaggio dopo un riavvio è lento o non risponde.** Il servizio che protegge i nomi si sta avviando: riprova dopo qualche secondo.

#### Prova nel programma

Come dottoressa Ferretti, chiedi al Copilot: *«Quali appuntamenti ho oggi? Segnalami le allerte cliniche.»* Poi passa a **Segreteria** nel menu in alto e fai la stessa domanda: confronta le risposte.

<a id="lezione-copilot-limiti"></a>

### 8.3 Cosa fa il Copilot e cosa no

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

---

<a id="modulo-impostazioni"></a>

## 9. Impostazioni della clinica

*Per il titolare e l'amministratore: dati, persone, agenda, documenti, Copilot.*

<a id="lezione-impostazioni-studio"></a>

### 9.1 Clinica e professionisti

*Dati della clinica, modalità di fatturazione, aspetto, professionisti, poltrone e catalogo dell'anamnesi.*

![Un professionista: profilo, ruolo, dati di fatturazione e azioni.](img/academy/32-impostazioni-professionisti.png)

*Un professionista: profilo, ruolo, dati di fatturazione e azioni.*

I dati dello studio e le persone che ci lavorano. Si impostano una volta all'avvio e si aggiornano quando cambia qualcosa.

**Per:** amministratore (menu **Impostazioni**). Nell'ambiente di prova scegli **Amministratore** nel menu in alto.

#### Clinica

Scheda **Clinica** (i dati della clinica in cui sei entrato): ragione sociale, partita IVA, codice fiscale, indirizzo, telefono, e-mail, sito, **PEC**, **codice SDI** e **IBAN**. Sono i dati che compaiono su preventivi e fatture: vanno compilati prima di emettere il primo documento.

Nella stessa scheda c'è la **modalità di fatturazione**:

- **Clinica (predefinito)** — le fatture sono intestate alla clinica;
- **Medico** — le fatture sono intestate al medico del preventivo (parcella), con i dati di fatturazione del medico e le sue [tariffe](#lezione-tariffe-medico).

#### Aspetto

In fondo alla scheda **Clinica**, il riquadro **Aspetto** decide come appare Oravelys a tutti. Lo vede solo il titolare dell'account; nello studio di prova, chi sceglie **Amministratore**.

- **Menu** — *Chiaro* o *Scuro*: il colore del menu a sinistra;
- **Tema predefinito** — *Automatico* (chiaro o scuro come il dispositivo), *Chiaro* o *Scuro*.

Con **Salva** le scelte valgono per tutte le sedi e per tutte le persone dell'account. Ognuno può poi cambiare il tema solo per sé, dal proprio nome in alto a destra ([L'interfaccia in un minuto](#lezione-interfaccia)).

#### Professionisti

Scheda **Professionisti**: l'elenco delle persone dello studio con il loro ruolo. Selezionandone una:

- **Profilo anagrafico** — nome, cognome, **ruolo** (dentista, igienista, ortodontista, chirurgo, assistente, segreteria, amministratore, altro), telefono, e-mail, *professionista attivo*;
- **Dati fatturazione** — partita IVA e dati per le parcelle, se lo studio fattura a nome dei medici;
- **Riassegna pazienti** — passa i pazienti a un altro medico (per esempio quando un collega lascia lo studio);
- **Disattiva** — il professionista non compare più nelle scelte, ma la sua storia resta;
- **Elimina** — solo per chi non ha storia.

**+ Nuovo Professionista** crea una persona; **Pazienti senza medico** elenca i pazienti senza un medico di riferimento, da assegnare.

#### L'account di un nuovo professionista

Se indichi un'**e-mail**, il programma crea un account e spedisce una **password temporanea**: al primo accesso il professionista ne sceglie una sua ([Accesso e password](#lezione-accesso-e-password)). Il ruolo decide cosa vede e come risponde il Copilot.

Nello **studio di prova** l'e-mail non si può impostare: i professionisti sono persone fittizie e non devono diventare account veri.

#### Anagrafiche

Le cliniche dell'account non si creano qui: le crea il titolare dalla sua pagina ([Amministrazione account](#lezione-ambiente-prova-studio)), poi ci entra e completa qui dati, orari, poltrone e il resto.

Scheda **Anagrafiche**:

- **Poltrone** — le poltrone della clinica in cui sei entrato: aggiungile, rinominale (gli appuntamenti seguono il nuovo nome), disattivale quando non si usano più. Si prenota solo sulle poltrone attive; una poltrona con appuntamenti non si elimina, si disattiva. Una clinica nuova parte con *Poltrona 1*. Oltre 8 poltrone attive il programma avvisa prima di aggiungerne: l'agenda giornaliera non le mostra più tutte insieme nemmeno su un monitor grande.
  Ogni poltrona può avere un **luogo** (facoltativo): con l'icona a forma di segnaposto accanto alla poltrona si apre il riquadro *Luogo*, dove indichi nome del luogo, indirizzo, CAP, città, provincia, telefono e note per il paziente (per esempio «citofono 3, secondo piano»). Serve a un ambulatorio distaccato o a chi lavora in più studi. Se è vuoto vale l'indirizzo della sede. Sotto il nome della poltrona compare un riepilogo del luogo; per toglierlo basta svuotare i campi e salvare. Con l'indirizzo serve anche la città, e CAP, città e provincia non si indicano senza l'indirizzo. **Attenzione**: modificare il luogo cambia anche i messaggi degli appuntamenti già fissati su quella poltrona; per un altro studio crea una poltrona nuova e disattiva la vecchia;
- **Anamnesi** — il catalogo delle voci dell'anamnesi, uguale per tutte le sedi: categorie, voci, quali sono **allerta**.

#### Prova nel programma

Come **Amministratore**, apri **Impostazioni → Professionisti**, seleziona *Gentili Michele* e guarda profilo e dati di fatturazione. Prova **Riassegna pazienti** senza confermare.

#### Codice della segreteria vocale

Giulia, la segreteria vocale, risponde da un **numero unico** per tutti gli studi Oravelys. Chi chiama arriva al vostro studio così:

1. dice nome e cognome: se il numero da cui chiama e il cognome sono di un vostro paziente, Giulia propone il vostro studio e chiede conferma;
2. altrimenti indica il **codice a 5 cifre** dello studio, a voce o con la tastiera del telefono;
3. oppure dice il nome dello studio o del dentista e la città.

Il codice è nella scheda **Clinica**, riquadro *Codice segreteria vocale*: scrivetelo sui promemoria, sul sito e alla reception. **Genera un nuovo codice** lo sostituisce (dopo una conferma): quello vecchio smette subito di funzionare.

Giulia nomina lo studio solo se numero **e** cognome corrispondono, così chi usa il telefono di un altro non scopre da quale dentista è in cura. Negli studi di prova i pazienti sono fittizi: si arriva allo studio solo con il codice.

**Nello studio di prova** Giulia può fare in tutto un numero limitato di **prenotazioni o spostamenti** (di base 5; le cancellazioni non contano). Il codice dello studio e quante operazioni restano sono nella **Dashboard**, nel riquadro *Prova Giulia al telefono*, e nell'e-mail di benvenuto; Giulia lo ricorda anche all'inizio della chiamata. Finite le operazioni, Giulia può solo cancellare appuntamenti. Generare un nuovo codice non le rimette a disposizione.

<a id="lezione-impostazioni-agenda"></a>

### 9.2 Agenda e visibilità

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

- **Per medico (predefinito)** — ogni medico vede e gestisce solo i propri pazienti;
- **Condivisi** — tutti i medici vedono e gestiscono tutti i pazienti della sede, cartella inclusa.

La segreteria vede sempre tutti i pazienti, ma non la cartella clinica. È una scelta che riguarda la riservatezza: va decisa con il responsabile della privacy dello studio.

#### Da sapere

- Cambiare orario o slot non sposta gli appuntamenti già fissati: un vecchio appuntamento fuori griglia resta com'è e si può modificare senza cambiarne l'orario.
- Dopo **Salva** le schermate dell'agenda usano subito i nuovi valori.

#### Prova nel programma

Come **Amministratore**, apri **Impostazioni → Agenda**, porta lo slot a **30 minuti** e salva. Apri **+ Appuntamento** e guarda l'elenco degli orari. Poi riporta lo slot a 15 minuti.

<a id="lezione-calendario-presenze"></a>

### 9.3 Calendario delle presenze

*Orario di ogni professionista, assenze e appuntamenti da spostare.*

Ogni professionista ha il suo **calendario delle presenze**: in quali giorni e a che ora è in sede, e quando è assente. Gli appuntamenti si fissano solo quando è presente.

**Per:** medici e igienisti (**Impostazioni → Il mio calendario**, per sé) e amministratore (**Impostazioni → Per professionista**, per tutti).

#### L'orario settimanale

L'amministratore sceglie prima il professionista. Poi:

- **Come lo studio** — vale l'orario dello studio ([Agenda e visibilità](#lezione-impostazioni-agenda)). È il punto di partenza di tutti;
- **Orario proprio** — per ogni giorno una o più **fasce** (per esempio lunedì 9-13 e 14-18, mercoledì solo 9-13). Un giorno senza fasce è un giorno in cui non è in sede. **+ Fascia** ne aggiunge una, il cestino la toglie.

Premi **Salva orario**. Due fasce dello stesso giorno non possono sovrapporsi.

#### Le assenze

Ferie, congressi e altre assenze si registrano a giorni interi: **Dal**, **Al** e **Tipo** (*Ferie*, *Congresso / formazione*, *Altra assenza*), poi **Aggiungi assenza**. Non scrivere mai il motivo di una malattia: basta *Altra assenza*.

Se nell'assenza cadono appuntamenti già fissati, il programma li **elenca** (giorno, ora, paziente): vanno spostati dall'agenda. Non li sposta mai da solo.

#### Cosa cambia nel resto del programma

- **Nuovo appuntamento** propone solo gli orari in cui il professionista scelto è in sede; se quel giorno non c'è, lo dice sotto l'orario.
- **Proponi orario**, il Copilot e Giulia cercano posti liberi solo nelle presenze.
- Un appuntamento fuori presenza viene **rifiutato** con il motivo e i primi orari liberi dello stesso professionista, da proporre al paziente.
- Gli appuntamenti già fissati **restano dove sono** anche se cambi l'orario: il controllo vale quando si fissa un appuntamento o se ne cambiano orario o professionista.

#### Prova nel programma

Come **Amministratore**, apri **Impostazioni → Per professionista**, scegli *Serena Amato* e guarda il suo orario. Prova a registrare un giorno di ferie in una data con appuntamenti e leggi l'elenco di quelli da spostare; poi togli l'assenza con il cestino.

<a id="lezione-impostazioni-documenti"></a>

### 9.4 Preventivi, fatture, visite di controllo e sistema

*Valori predefiniti dei documenti, intervalli delle visite di controllo, preferenze, scheda Sicurezza.*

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

A chi è intestata la fattura (studio o medico) si sceglie nella scheda Clinica: [Clinica e professionisti](#lezione-impostazioni-studio).

#### Visite di controllo

- **Intervallo visita di controllo** — 3, 6, 9 o 12 mesi dall'ultima visita;
- **Intervallo secondo richiamo** — mesi dall'ultima visita oltre i quali una visita di controllo ancora aperta diventa *Secondo richiamo*, a priorità alta;
- **Template del promemoria della visita di controllo** — il testo del messaggio al paziente, con {paziente}, {studio} e {telefono} al posto di nome del paziente, nome e telefono della sede. Lo trovi in **Registra contatto**, da copiare o da inviare per e-mail o WhatsApp.

Sono i valori che usa **Genera visite di controllo**: [Le visite di controllo](#lezione-richiami). Un medico o un igienista può impostare intervalli e testo propri (**Impostazioni → Le mie visite di controllo**): valgono per i pazienti la cui ultima visita è stata con lui.

Allo stesso modo, nella fatturazione a nome dei medici, ciascuno può avere metodo di pagamento, scadenza, prefisso e IBAN propri (**Impostazioni → La mia fatturazione**). L'amministratore li vede e li cambia in **Impostazioni → Per professionista**.

#### Sistema

- **WhatsApp** — impostazione generale della sede, la cambia l'amministratore:
  - **WhatsApp attivo**: spento, i pulsanti WhatsApp spariscono da visite di controllo, appuntamenti e «Avvisa il paziente»; restano e-mail e «non serve».
  - **Numero WhatsApp Business dello studio**: quello del titolare. I messaggi si aprono su questo account (telefono o WhatsApp Web) con il testo pronto, la segreteria preme invio, e lì arrivano le risposte dei pazienti.
  - **Modalità**: oggi **Manuale** (gratis, lo invia una persona). **Automatico** arriverà più avanti: i messaggi partiranno da soli e le risposte andranno alla segreteria e al medico che segue il paziente, con un costo a messaggio fissato da Meta.

- **Errori intelligenti** — quando un'operazione fallisce, il messaggio tecnico viene riscritto in linguaggio semplice dall'AI. Spento, compare il messaggio originale e non viene inviato nulla.
- **Righe appuntamenti in Dashboard** — quante righe mostrare per pagina.
- **Note delle allergie nella scheda paziente** — oltre quanti caratteri si accorcia la nota di un'allergia nell'intestazione del paziente: 20, 40, 60 o 80, oppure un numero da 10 a 200 (predefinito 40; un valore fuori da questi limiti vale come il predefinito). Il nome dell'allergia non si accorcia mai e la nota intera si legge col mouse o col tocco. Vale sul dispositivo su cui la salvi.
- **Versione applicazione** — utile quando si scrive all'assistenza.

#### Sicurezza

La scheda **Sicurezza** compare solo al titolare. Ogni volta che qualcuno apre o modifica dati clinici, il programma lo scrive nel **registro degli accessi**: non si cancella e non si modifica. Qui lo tieni d'occhio:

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

Come **Amministratore**, apri **Impostazioni → Visite di controllo** e guarda gli intervalli. Poi apri **Visite di controllo** dal menu e prova **Genera visite di controllo**.

<a id="lezione-impostazioni-ai"></a>

### 9.5 Copilot e AI

*Modo del Copilot (spento, amministrativo, clinico) e istruzioni.*

Come si comporta il Copilot nello studio: se risponde, a chi, e con quali istruzioni.

**Per:** titolare dello studio (Impostazioni → **AI**). Nello studio di prova: **Amministratore**.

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

Come **Amministratore**, apri **Impostazioni → AI**, passa a **Amministrativo** e salva. Torna al tuo nome, apri il Copilot e leggi il messaggio di apertura. Poi rimetti **Clinico**.

<a id="lezione-ambiente-prova-studio"></a>

### 9.6 Ambiente di prova e amministrazione dell'account

*Esercitarsi senza toccare i dati veri; sedi, esportazione, chiusura.*

Per chi usa Oravelys con i propri pazienti: provare senza rischi, gestire le sedi, esportare i dati e, se serve, chiudere l'account.

**Per:** titolare dello studio.

#### L'ambiente di prova dello studio

Quando è attivo, in alto compare il pulsante **Ambiente di prova**. Apre una copia dello studio con **pazienti di esempio**: i dati veri non si toccano. È il posto dove il personale nuovo si esercita e dove provi una funzione prima di usarla con i pazienti. Per tornare allo studio vero usa il pulsante con la freccia **Torna a …** in alto: sugli schermi più stretti resta la sola freccia.

Nell'ambiente di prova in alto c'è anche il menu **Anteprima ruolo**, per vedere lo studio come lo vedono medico, segreteria o amministratore: cambiano le schermate e le risposte del Copilot, e con **Amministratore** compaiono le Impostazioni dello studio di prova. Ciò che registri resta a tuo nome, e l'avviso con il tuo nome te lo ricorda quando scegli un'altra persona. Vedi la lezione [Medico, segreteria o amministratore](#lezione-punto-di-vista).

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

---

<a id="modulo-riferimento"></a>

## 10. Riferimento

*Le parole del programma, con il loro significato preciso.*

<a id="lezione-glossario"></a>

### 10.1 Glossario

*I termini del manuale, in ordine alfabetico.*

Le parole del programma, con il loro significato preciso. Il resto del manuale le usa sempre in questo senso.

**Per:** tutti.

| Termine | Significato |
|---|---|
| **Account** | l'abbonamento a Oravelys, con una o più cliniche; lo crea e lo gestisce il **titolare** |
| **Allerta** | voce dell'anamnesi da ricordare prima di trattare il paziente (allergia, anticoagulanti, cardiopatia…); compare in dashboard, agenda, scheda di seduta |
| **Ambiente di prova** | copia dello studio con dati di esempio, per esercitarsi senza toccare i dati veri |
| **Amministratore** | chi configura la clinica (Impostazioni); il **titolare** gestisce in più, dalla pagina *Amministrazione account*, cliniche, utenti, esportazione e chiusura dell'account |
| **Annullamento** | modo di togliere validità a una nota firmata (o a una bozza abbandonata): la nota resta leggibile, con il motivo |
| **Anteprima** | ciò che il Copilot mostra prima di una modifica; niente è salvato finché non confermi |
| **Appuntamento collegato** | appuntamento creato dal piano di cura, che porta con sé le sue prestazioni |
| **Avviso al paziente** | messaggio da mandare dopo una prenotazione, uno spostamento o una cancellazione (WhatsApp o e-mail); chi non lo manda subito lo ritrova in Dashboard, *Da avvisare* |
| **Cancellazione logica** | eliminazione che nasconde il dato ma non lo distrugge: resta nel database, con chi l'ha fatta e perché. Un paziente cancellato lo può ripristinare il titolare |
| **Clinica** | la sede fisica in cui lavori: dati, orari, poltrone e professionisti sono suoi. Un account può averne più d'una; si creano dalla pagina del titolare |
| **Episodio** | una visita o un contatto fuori visita, con la fotografia del paziente prima e dopo |
| **Esito** | ciò che dichiari per una prestazione in seduta: *Eseguita*, *Rinviata*, *Non eseguita* |
| **Fatturabile** | preventivo con tutte le prestazioni eseguite e non ancora fatturato |
| **FDI** | numerazione internazionale dei denti (11-18, 21-28, 31-38, 41-48; decidui 51-85) |
| **In sospeso** | prestazione rimasta senza esito in una seduta chiusa o mancata: da riprogrammare o togliere dal piano |
| **Ingresso tardivo** | episodio la cui fotografia d'ingresso è stata scattata alla registrazione, perché la visita non era stata avviata |
| **Integrazione (addendum)** | aggiunta o correzione a una nota firmata, con motivo e testo: la nota resta com'era |
| **Listino** | elenco delle prestazioni con prezzi, durate e regole (menu Prestazioni) |
| **Modalità del Copilot** | *spento*, *amministrativo* (dati organizzativi) o *clinico* (anche la cartella, solo medici) |
| **Nota di credito** | documento che storna una fattura emessa, per intero |
| **Nota firmata** | nota del diario chiusa dalla firma: il contenuto non si modifica più, si può solo integrare o annullare |
| **Nota precedente alla firma** | nota scritta prima che esistesse la firma: si legge e si integra, non si modifica né si annulla |
| **Persona** | nell'ambiente di prova, il ruolo da cui guardi lo studio (menu in alto) |
| **Piano di cura** | elenco delle prestazioni previste per un paziente, con il loro stato |
| **Poltrona** | il posto di lavoro in cui si svolge l'appuntamento (*Poltrona 1*, *Poltrona 2*…), una colonna dell'agenda; l'elenco si gestisce in Impostazioni → Anagrafiche → Poltrone |
| **Pseudonimo** | nome sostitutivo con cui i dati di un paziente escono verso il servizio AI, al posto di quello vero |
| **Registro degli accessi** | elenco inalterabile di chi ha consultato o modificato dati clinici, con data e ora; il titolare lo controlla da Impostazioni → Sicurezza |
| **Scheda di seduta** | schermata in cui il medico registra cosa è stato fatto all'appuntamento |
| **Sede** | sinonimo di *clinica* |
| **Seduta** | l'appuntamento visto dal lato clinico: si avvia, si registra, si chiude |
| **Slot** | passo della griglia dell'agenda (15, 20, 30 o 60 minuti): orari e durate si scelgono a slot |
| **Stato dell'appuntamento** | *Programmato, Confermato, Presente, In corso, Completato, Cancellato, Non presentato* |
| **Tariffa del medico** | prezzo personale di un medico, diverso dal listino, usato quando si fattura a nome del medico |
| **Titolare** | chi ha creato l'account e lo amministra. Negli studi veri, se al primo accesso risponde di essere dentista o igienista, lavora sui pazienti e compare in agenda; altrimenti non apre la cartella clinica |
| **Visita di controllo** | paziente da ricontattare per un controllo periodico, igiene o terapia da completare. Prima si chiamava «richiamo» |

#### Prova nel programma

Tieni aperto il glossario quando leggi le altre lezioni: ogni parola in grassetto che non conosci è qui.

---
