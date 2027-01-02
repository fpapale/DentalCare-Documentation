# Oravelys — Guida per la segreteria

> Versione 31 dicembre 2026. Generato dalle lezioni dell'**Academy**, il manuale ufficiale dentro il programma (`tools/genera_manuale.py`): per correggerlo si corregge la lezione e si rigenera. Le schermate vengono dall'ambiente dimostrativo: nomi e dati dei pazienti sono fittizi.

Il percorso dice cosa fare e in che ordine; le lezioni che richiama seguono, nell'ordine in cui compaiono. Il resto è nel [manuale integrale](MANUALE_UTENTE.md).

## Indice

- [Percorso della segreteria](#lezione-percorso-segreteria)
- [L'interfaccia in un minuto](#lezione-interfaccia)
- [La dashboard](#lezione-dashboard)
- [Trovare un paziente](#lezione-cercare-paziente)
- [Registrare un nuovo paziente](#lezione-nuovo-paziente)
- [Le viste dell'agenda](#lezione-viste-agenda)
- [Fissare un appuntamento](#lezione-nuovo-appuntamento)
- [Gestire gli appuntamenti](#lezione-gestire-appuntamenti)
- [Dal paziente in sala alla visita in corso](#lezione-inizia-visita)
- [Preventivi e avanzamento](#lezione-preventivi)
- [Fatture, acconti e storni](#lezione-fatturazione)
- [Le visite di controllo](#lezione-richiami)
- [Il magazzino](#lezione-magazzino)
- [Paziente non presentato](#lezione-paziente-non-presentato)
- [Ottimizzazione dell'agenda](#lezione-ottimizzazione-agenda)
- [Spostare o annullare un appuntamento collegato](#lezione-spostare-appuntamento-collegato)
- [I vincoli dell'agenda](#lezione-vincoli-agenda)
- [Accesso d'urgenza](#lezione-accesso-urgenza)
- [Documenti, immagini e file 3D](#lezione-documenti-immagini-3d)
- [Medico, segreteria o amministratore](#lezione-punto-di-vista)
- [L'assistente alla poltrona](#lezione-assistente-poltrona)
- [Chiedere al Copilot](#lezione-copilot)

---

<a id="lezione-percorso-segreteria"></a>

## 2.1 Percorso della segreteria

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
- Un dentista ha aperto una cartella in urgenza e la visita è *da regolarizzare*: [Accesso d'urgenza](#lezione-accesso-urgenza).
- Alla registrazione leggi «Potrebbe esserci già», o un medico ti chiede di un paziente che non trova: [Registrare un nuovo paziente](#lezione-nuovo-paziente).
- Una fattura da correggere: [Fatture, acconti e storni](#lezione-fatturazione).

#### 5. Cosa vede la segreteria, e cosa no

La segreteria organizza lo studio, non legge la cartella clinica.

- **Allerte**: dove il medico vede il dettaglio, tu vedi solo un'icona neutra, **Allerta clinica**, senza dire di cosa si tratta. Se l'ultimo orario della giornata è indicato, il programma dice solo *«Si può prenotare solo l'ultimo orario della giornata (dalle HH:mm).»*: [I vincoli dell'agenda](#lezione-vincoli-agenda).
- **Documenti**: solo **Consenso informato** e **Documento amministrativo** ([Documenti, immagini e file 3D](#lezione-documenti-immagini-3d)).
- **Niente cartella**: non vedi piani di cura, diario, odontogramma né note.
- **Prenotare dal piano**: nella scheda **Prestazioni da pianificare** il pulsante **Pianifica** fissa un appuntamento per una prestazione ancora da pianificare.
- **Preventivo**: con **Importa dal Piano di Cura** parti senza voci selezionate; scegli le prestazioni una per una oppure usa **Seleziona tutte**.
- **Stati dell'appuntamento**: puoi segnare *Presente*, ma non portare un appuntamento a *In corso* o *Completato*, e non puoi nemmeno toglierlo da questi stati: lo fa il medico in seduta.
- **Avanzamento**: vedi il conteggio, per esempio *2/4 eseguite*, ma non lo segni tu.

Nell'ambiente di prova, scegliendo *Segreteria* valgono anche i suoi permessi: niente cartella clinica né radiografie. Lo spiega [Medico, segreteria o amministratore](#lezione-punto-di-vista).

L'**assistente alla poltrona** ha ancora meno: vede solo la seduta in corso, con le prestazioni previste, le allerte e gli esami. Può importare un esame e scattare una foto, che il dentista poi verifica. Le sue regole: [L'assistente alla poltrona](#lezione-assistente-poltrona).

#### 6. Il Copilot come aiuto

Per te il Copilot è **amministrativo**: trova orari liberi, sposta appuntamenti (con conferma), dice chi contattare. Non dà indicazioni cliniche. [Chiedere al Copilot](#lezione-copilot).

#### Prova nel programma

Scegli **Segreteria** nel menu in alto, apri la dashboard e segui la tabella della giornata tipo dall'inizio alla fine.

<a id="lezione-interfaccia"></a>

## 1.2 L'interfaccia in un minuto

*Menu, contenuto, pannello laterale, spazio sul tablet, tema chiaro o scuro e striscia degli errori.*

![La segnalazione di un errore: cosa non è riuscito e perché.](img/academy/20-pannello-errori.png)

*La segnalazione di un errore: cosa non è riuscito e perché.*

Ogni schermata di Oravelys ha la stessa struttura: dopo cinque minuti sai sempre dove guardare.

**Per:** tutti.

#### Le tre zone

- **Menu a sinistra**: Academy, Dashboard, Copilot AI, Agenda, Pazienti, Preventivi, Fatturazione, Visite di controllo, Magazzino, Prestazioni e Impostazioni (per medici e igienisti solo le schede personali: tariffe, visite di controllo, fatturazione e calendario). Le voci cambiano con il ruolo: la segreteria non vede ciò che è solo clinico; **Analisi** compare solo al titolare e all'amministratore, dove i report sono attivi; negli studi veri il titolare ha in più **Amministrazione** e, se è anche dentista o igienista, in Impostazioni trova le schede dell'amministratore più le sue.
- **Contenuto al centro**: la sezione in cui stai lavorando.
- **Pannello a destra**, sugli schermi larghi: indicatori e scorciatoie della sezione (per esempio le visite di controllo urgenti o le scorte in esaurimento).

In alto trovi il nome della sezione in cui sei, il nome dello studio, la data di oggi, il menu **Anteprima ruolo** (nell'ambiente di prova) e, a destra, il tuo nome con la tua foto: cliccandolo puoi uscire o scegliere il tema. Sugli schermi più stretti alcune di queste voci si nascondono per fare spazio.

#### Più spazio sul tablet

- **Riduci menu**, in fondo al menu, lo riduce alle sole icone; lo stesso pulsante lo riallarga.
- Il pulsante in alto nel pannello destro lo **nasconde**; una striscia sottile sul bordo lo riapre.

Le due scelte restano memorizzate sul dispositivo: sul tablet puoi lavorare con menu ridotto e pannello nascosto, sul computer con tutto aperto.

#### Chiaro o scuro

Il colore del menu e il tema di tutto l'account (tutte le sedi) li sceglie il titolare o un amministratore, in **Impostazioni → Clinica → Aspetto** ([Clinica e professionisti](MANUALE_UTENTE.md#lezione-impostazioni-studio)).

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

Compare solo quando c'è qualcosa da fare: i pazienti a cui va comunicata una **prenotazione**, uno **spostamento** o una **cancellazione** e che nessuno ha ancora avvisato. Ci finiscono le operazioni fatte da **Giulia** al telefono (l'e-mail l'ha già mandata lei: resta da decidere WhatsApp) e quelle per cui qualcuno ha scelto «Più tardi». **Avvisa** apre la finestra [Avvisa il paziente](#lezione-gestire-appuntamenti); se gli avvisi sono più d'uno, **Avvisa uno dopo l'altro** li propone in fila.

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

- **Note da firmare**: le tue note cliniche ancora in bozza. Il riquadro dice anche quante sono *abbandonate* e quante sono su pazienti che non vedi più. Firmarle resta sempre un tuo gesto: [Diagnosi, prescrizioni e documenti](MANUALE_UTENTE.md#lezione-diagnosi-prescrizioni-documenti).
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

<a id="lezione-nuovo-paziente"></a>

## 3.2 Registrare un nuovo paziente

*I tre passi dell'anagrafica e il codice fiscale.*

Registrare un paziente richiede un minuto, in tre passi.

**Per:** segreteria, amministratore e personale clinico.

#### Prima di cominciare

Di solito registra la **segreteria**, ma possono farlo anche medici e igienisti. Chi registra da un ruolo clinico senza indicare un medico di riferimento lo diventa lui: così il paziente compare nel suo elenco anche quando la sede ha la visibilità «per medico». Il pulsante **+ Nuovo paziente** compare in alto nell'elenco dei pazienti.

#### I tre passi

1. **Dati anagrafici** — per registrare il paziente bastano **cognome, nome e telefono**; data di nascita, sesso e codice fiscale si possono completare dopo (utile alla prima visita, quando i dati non sono ancora tutti a portata di mano). Il codice fiscale, se lo scrivi, viene controllato mentre digiti; per un paziente straniero senza codice italiano c'è l'apposita opzione.
2. **Contatti** — il telefono è obbligatorio; e-mail e indirizzo sono facoltativi.
3. **Note organizzative** — preferenze di orario, lingua, come contattare il paziente. **Allergie, farmaci e malattie non si scrivono qui**: si registrano in [Anamnesi](MANUALE_UTENTE.md#lezione-anamnesi), dalla scheda del paziente. Se il paziente riferisce un'allergia alla segreteria, avvisa il medico prima della visita.

**Avanti** controlla i campi del passo e segnala quelli mancanti o non validi. Premi **Salva** nell'ultimo passo: se manca ancora qualcosa, il programma torna al passo da completare e dice cosa manca.

#### «Potrebbe esserci già»

Se nella sede c'è già un paziente con lo **stesso cognome e nome** e, in più, la stessa data di nascita o lo stesso telefono, il programma si ferma prima di registrare. Se è la stessa persona, una seconda cartella partirebbe **vuota, senza allergie né terapie**.

- **Apri la sua cartella** compare se puoi vedere quel paziente: controlla che sia la stessa persona.
- Se non lo segui tu, il programma ti dice solo di chiedere alla segreteria. Se devi curarlo adesso c'è l'[accesso d'urgenza](#lezione-accesso-urgenza).
- **È un'altra persona, registra**: gli omonimi esistono, per esempio due familiari con lo stesso nome e lo stesso telefono. Il programma non decide al posto tuo.

#### Da sapere

Senza codice fiscale il paziente si registra e si cura normalmente, ma **la fattura non si può emettere**: il programma ti invita a completare l'anagrafica. Anche la modifica dell'anagrafica si salva senza codice fiscale.

Data di nascita e codice fiscale sono **cifrati** nel database, con una chiave diversa per ogni studio: sono i dati personali più delicati dell'anagrafica.

#### Prova nel programma

Registra un paziente inventato (per esempio *Mario Prova*, nato il 1° gennaio 1980) e cercalo nell'elenco. Ricorda: niente dati di pazienti veri.

<a id="lezione-viste-agenda"></a>

## 4.1 Le viste dell'agenda

*Prossimi, giorno, settimana, mese; stati, filtri e griglia degli slot.*

![La vista Giorno: una colonna per poltrona, i pulsanti per scegliere le poltrone mostrate, una riga tratteggiata per ogni slot.](img/academy/03-segreteria-agenda.png)

*La vista Giorno: una colonna per poltrona, i pulsanti per scegliere le poltrone mostrate, una riga tratteggiata per ogni slot.*

L'agenda mostra gli appuntamenti della sede in quattro modi, scelti dalla barra in alto.

**Per:** tutti. Il medico e l'igienista vedono i propri appuntamenti; segreteria e amministratore tutta la sede.

#### Le viste

- **Prossimi** — gli appuntamenti da ora in poi, in ordine di orario, con il pulsante **Seduta** per i ruoli clinici. In fondo, **Già trascorsi oggi** raccoglie quelli finiti: è il posto dove registrare le sedute a fine mattinata.
- **Giorno** — la griglia oraria, una colonna per poltrona. Le ore sono quelle di lavoro della sede e una linea tratteggiata segna ogni **slot** (per esempio ogni 15 minuti). La linea rossa è l'ora attuale. Le poltrone sono quelle attive della clinica, nell'ordine e con i colori dell'anagrafica ([Impostazioni → Clinica → Poltrone](MANUALE_UTENTE.md#lezione-impostazioni-studio)). Se non ci stanno tutte, l'agenda scorre in orizzontale e la colonna degli orari resta ferma; con i pulsanti **Poltrone** sopra la griglia scegli quali mostrare (la scelta resta su quel computer o tablet).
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

Accanto al nome compaiono le **allerte cliniche** del paziente: triangolo rosso per un'allergia, flacone arancione per i farmaci in corso, cartellino con la croce per una condizione clinica ([L'anamnesi e le allerte](MANUALE_UTENTE.md#lezione-anamnesi)). La segreteria vede solo l'icona neutra *Allerta clinica*, senza dettagli.

#### Da sapere

- L'agenda segue le impostazioni della sede: **orario di lavoro**, **giorni lavorativi** e **durata dello slot** (Impostazioni → Agenda). Cambiandoli cambia la griglia.
- I giorni festivi sono evidenziati: non si possono prenotare.
- Gli appuntamenti non si spostano trascinandoli: si modificano dalla scheda del paziente o con il Copilot. Lo spiega [Gestire gli appuntamenti](#lezione-gestire-appuntamenti).

#### Prova nel programma

Apri l'agenda, passa alla vista **Settimana** e trova il giorno più pieno. Aprilo in vista **Giorno** e guarda dove cadono le linee degli slot.

<a id="lezione-nuovo-appuntamento"></a>

## 4.2 Fissare un appuntamento

*Orari a slot, durata, Proponi orario e prenotazione dal piano.*

![Un nuovo appuntamento: orari a passi di slot e primi orari liberi proposti.](img/academy/35-nuovo-appuntamento.png)

*Un nuovo appuntamento: orari a passi di slot e primi orari liberi proposti.*

Un appuntamento si fissa da **+ Appuntamento** in agenda, da **+ Nuovo** nella scheda del paziente o, meglio ancora, dal piano di cura con l'icona **Pianifica appuntamento** (il calendario con la spunta) accanto alla prestazione. La segreteria parte dalla scheda **Prestazioni da pianificare**.

**Per:** segreteria, medici, igienisti. Un medico prenota per sé: il suo nome è già scelto.

#### I campi

1. **Paziente** — scrivi almeno due lettere del nome o del cognome e scegli dall'elenco. Con la visibilità «per medico» medici e igienisti trovano solo i pazienti che seguono; per gli altri prenota la segreteria.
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

Fissa un controllo per *Marco Rossi* con **Proponi orario**. Poi apri il piano di cura di *Silvia Conti* (lezione [Il piano di cura](MANUALE_UTENTE.md#lezione-piano-di-cura)) e prova **Pianifica appuntamento** su una prestazione da pianificare: confronta le due strade.

<a id="lezione-gestire-appuntamenti"></a>

## 4.3 Gestire gli appuntamenti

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

#### Appuntamenti presi da Giulia

Un appuntamento preso al telefono mostra in agenda che cosa ha chiesto il paziente, per esempio «**Richiesta tel.: Igiene orale**». È una richiesta, non una voce del piano di cura: quando colleghi una prestazione del piano, in agenda compare quella.

#### Avvisa il paziente

Ogni volta che un appuntamento viene **prenotato**, **spostato** (giorno, ora o professionista; non la sola poltrona) o **cancellato**, da te, dal Copilot o da Giulia, il programma prepara l'avviso al paziente. Nel gestionale si apre subito la finestra **Avvisa il paziente**:

- **WhatsApp**: si apre WhatsApp (app o WhatsApp Web dello studio) con il messaggio già scritto, con il nuovo orario e, per uno spostamento, quello di prima; lo inviate voi dal vostro WhatsApp Business;
- **E-mail**: parte dal programma, all'indirizzo del paziente;
- **Non serve avvisarlo**: per esempio se l'hai concordato al telefono con lui;
- **Più tardi**: l'avviso resta nell'elenco **Da avvisare** della [Dashboard](#lezione-dashboard).

Se la poltrona dell'appuntamento ha un **luogo** (*Impostazioni → Clinica → Poltrone*, [Clinica e professionisti](MANUALE_UTENTE.md#lezione-impostazioni-studio)), l'e-mail e il messaggio WhatsApp indicano quel luogo (con il nome della clinica tra parentesi); l'indirizzo della poltrona vale se ha la via, altrimenti resta quello della clinica, e telefono e note del luogo compaiono solo se compilati. L'avviso di annullamento riporta soltanto il luogo e l'orario; senza luogo restano i dati della clinica.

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

## 4.4 Dal paziente in sala alla visita in corso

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

Con la visibilità «per medico» ([Agenda e visibilità](MANUALE_UTENTE.md#lezione-impostazioni-agenda)) medici e igienisti vedono solo le visite di controllo dei pazienti che seguono. Segreteria e titolare le vedono tutte, e hanno anche la colonna **Medico** e questi filtri:

- **Tutte** e **Scadute**;
- **Senza medico di riferimento** — nella scheda del paziente non è indicato un medico di riferimento;
- **Medico non più attivo** — il medico di riferimento non lavora più nella sede.

Le ultime due sono da guardare con regolarità: se la segreteria non se ne occupa, nessuno contatta quei pazienti per il controllo. Il medico di riferimento si assegna in [Clinica e professionisti](MANUALE_UTENTE.md#lezione-impostazioni-studio).

**Genera visite di controllo** lavora su tutta la sede. Con la visibilità «per medico» lo usano solo segreteria e titolare; con la visibilità «condivisa» anche medici e igienisti.

#### Registrare un contatto

Dal menu della visita di controllo, **Registra contatto**: canale (telefono, e-mail, WhatsApp), esito (risposto, non risponde, messaggio lasciato, confermato, rifiutato) e note. Lo storico dei contatti resta nella visita di controllo: chi chiama dopo di te sa cosa è già stato detto. Passando il mouse su una riga, il pannello a destra mostra lo storico di quella visita di controllo (esito, data e ora, note, chi ha chiamato); un clic sulla riga lo tiene fermo, comodo sul tablet. Dopo il salvataggio il nuovo contatto compare lì e la colonna Contatti mostra il numero e la data dell'ultimo. Il primo contatto porta la visita di controllo da «Da contattare» a «Contattata» da sola; gli altri passaggi (in attesa, confermata, chiusa) li fai tu dal menu della colonna Stato.

Nella stessa finestra c'è il **testo del promemoria** con il nome del paziente già inserito, e tre modi per mandarlo:

- **Invia per e-mail** — parte dal programma, all'indirizzo del paziente; le risposte arrivano all'e-mail dello studio;
- **Apri in WhatsApp** — si apre WhatsApp (app o WhatsApp Web dello studio) con il testo pronto: lo invii tu dal vostro WhatsApp Business;
- **Copia** — per incollarlo dove vuoi.

Con e-mail e WhatsApp il contatto si registra da solo (canale e «messaggio lasciato») e compare nello storico; se l'e-mail non parte, il programma lo dice e non registra niente. Il testo si cambia in [Impostazioni → Agenda → Visite di controllo](MANUALE_UTENTE.md#lezione-impostazioni-documenti).

#### Da sapere

**Genera visite di controllo** crea le visite di controllo per i pazienti senza un controllo recente, con l'intervallo impostato dallo studio (sei mesi, se non è cambiato). Se un paziente ha già una visita di controllo aperta e ha superato anche il secondo intervallo, la visita di controllo diventa *Secondo richiamo* ad alta priorità. Nell'ambiente di prova nessun messaggio parte davvero verso i pazienti: l'e-mail arriva a te, e in WhatsApp scegli tu a chi mandarlo (i numeri dei pazienti sono fittizi).

#### Prova nel programma

Apri le visite di controllo, prendi la prima *da contattare* ad alta priorità e registra una telefonata con esito *messaggio lasciato*.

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

<a id="lezione-paziente-non-presentato"></a>

## 5.1 Paziente non presentato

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

Con la visibilità **per medico** ([Agenda e visibilità](MANUALE_UTENTE.md#lezione-impostazioni-agenda)) ogni medico vede e applica solo le proposte della **propria agenda**. Se chiede quelle di un collega, il Copilot rifiuta e non mostra niente. Segreteria e titolare vedono tutte le proposte della sede.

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
4. Scegli la persona **Amministratore** e apri **Impostazioni → Agenda → Ottimizzazione agenda**: guarda le regole per categoria e i valori consigliati. Tre pazienti con la stessa otturazione di Giorgia Valli non vengono mai proposti, ognuno per un motivo: **Davide Orsini** ha «Non spostare», **Teresa Galli** ha un'anamnesi severa, **Pietro Riva** è stato operato da poco ed è nel blocco post-operatorio.

Da sapere, nella prova:

- l'ottimizzazione non legge le note degli appuntamenti: decidono le caselle e le regole;
- «fine giornata» per i pazienti con anamnesi severa è una regola del programma, non un'indicazione clinica;
- il blocco post-operatorio parte solo quando l'intervento è segnato come eseguito nel piano di cura;
- i tempi preimpostati (48 ore di preavviso, 2 ore di anticipo, 28 giorni di orizzonte, 21 giorni di blocco post-operatorio) sono valori prudenziali del programma, non linee guida cliniche;
- per rifare la prova, o se sono passati più di 10 giorni, usa **Ripristina i dati di esempio**: le date ripartono da oggi;
- non inserire dati di pazienti veri.

Nel tuo studio vero, da titolare: apri **Impostazioni → Agenda → Ottimizzazione agenda**, leggi la guida a lato, guarda i valori consigliati e fai scegliere al direttore sanitario quali caselle spuntare.

<a id="lezione-spostare-appuntamento-collegato"></a>

## 5.5 Spostare o annullare un appuntamento collegato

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

## 5.6 I vincoli dell'agenda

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
| **Paziente di un collega**, con visibilità «per medico» | medici e igienisti prenotano solo i pazienti che seguono: *Non trovo questo paziente fra quelli che segui* | chiedi alla segreteria; se è un'urgenza, [accesso d'urgenza](#lezione-accesso-urgenza) |
| **Ultimo orario della giornata** indicato per il paziente | si può prenotare solo l'ultimo orario della giornata | *Proponi orario* propone solo quello |

#### L'ultimo orario della giornata

Per alcuni pazienti l'anamnesi porta un'**indicazione clinica** che chiede di fissare la visita a fine giornata. Il programma mostra il vincolo con questo messaggio: *«Si può prenotare solo l'ultimo orario della giornata (dalle HH:mm).»* La segreteria vede solo questo messaggio, senza il motivo; il medico vede anche il motivo, nella cartella e nel messaggio. Quando l'indicazione non è più attiva, il vincolo sparisce.

#### Il Copilot

Anche il Copilot rispetta gli stessi vincoli. A una richiesta come *«alle 14:10»* risponde proponendo gli slot vicini e chiedendo quale va bene; quando sposta un appuntamento e trova un conflitto, propone gli orari liberi del medico o le poltrone libere. L'assistente telefonica riceve dal programma lo stesso rifiuto, con gli stessi orari da proporre.

#### Prova nel programma

Apri **+ Appuntamento**, scegli un sabato: il programma lo segnala. Poi scegli un giorno feriale e guarda l'elenco degli orari: sono solo quelli della griglia.

<a id="lezione-accesso-urgenza"></a>

## 3.5 Accesso d'urgenza

*Curare adesso il paziente di un collega assente, con allergie e terapie davanti.*

Un paziente sta male, lo segue un collega che non c'è, e non c'è nemmeno la segreteria. L'**accesso d'urgenza** ti apre la sua cartella fino a stasera: vedi allergie e terapie prima di curarlo.

**Per:** dentisti, ortodontisti e chirurghi, negli studi con la visibilità «per medico» ([Agenda e visibilità](MANUALE_UTENTE.md#lezione-impostazioni-agenda)). L'igienista, in urgenza, chiama un dentista. Con la visibilità «condivisa» non serve: vedi già tutti i pazienti.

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

<a id="lezione-documenti-immagini-3d"></a>

## 6.8 Documenti, immagini e file 3D

*Caricare e aprire radiografie, foto, scansioni 3D e referti; consultare i file DICOM; annullare e ripristinare un documento.*

Nella scheda **Documenti** del paziente conservi radiografie, foto, scansioni 3D, progetti del laboratorio, referti e consensi, e li apri a tutto schermo.

**Per:** medici e igienisti. La segreteria e il titolare che non è un professionista vedono e caricano solo **Consenso informato** e **Documento amministrativo**.

#### Trovare un documento

I documenti sono in ordine di **data dell'esame**, dal più recente; quelli senza data stanno in fondo. I filtri in alto li dividono in **Radiografie e altri esami**, **Foto**, **Modelli 3D** e **Referti e altro**; compaiono anche **Da verificare** e **Annullati**, quando ce ne sono. Gli ultimi cinque si aprono anche dalla **Cartella Clinica**, nel riquadro *Esami e documenti*.

La data scritta sul riquadro è sempre quella dell'esame, della foto o del documento. Se manca, lo dice: *Data dell'esame non nota*, oppure *Data non indicata · caricato il…* per i documenti caricati prima che la data fosse obbligatoria.

#### Aggiungere un documento

1. Premi **Aggiungi documento** e poi **Scegli il file**.
2. Scegli il **Tipo**: non è mai già scelto.
3. Scrivi la **data**, oppure spunta **Non nota**.
4. Per una radiografia o un altro esame per immagini indica la **Provenienza**: *Nostra sede* o *Altro centro*. Per un altro centro puoi scriverne il nome.
5. Per una radiografia endorale indica il **dente**, anche più di uno, oppure scegli *Dente non indicato*. Va bene anche un dente da latte, mancante o un impianto. Per foto, scansioni e altre radiografie il dente è facoltativo.
6. Se vuoi, completa titolo, **Eseguita da** e note, poi premi **Carica**.

Se manca qualcosa, il pulsante **Carica** resta spento e la scritta sotto dice che cosa serve. Un documento caricato mentre è aperto un episodio vi resta collegato.

*Eseguita da* è chi ha fatto l'esame; *Importata da* è chi ha caricato il file, e la scrive il programma. Sono due cose diverse, e la prima non si compila mai da sola. Chi non lavora più nello studio si trova in fondo all'elenco, fra i *Non più attivi*. Se chi ha eseguito l'esame non c'è, lascia *Non indicato* e scrivilo nelle note: non scegliere un altro nome. Per un esame di un altro centro il campo non compare.

Per una foto puoi indicare **Foto allo specchio**: *Sì* vuol dire che nell'immagine destra e sinistra sono scambiate. Se l'hai già raddrizzata, scegli *No*.

#### Quali file

| File | Che cosa succede |
|---|---|
| **JPEG, PNG, WebP** | si aprono a tutto schermo |
| **PDF** | si apre a tutto schermo, pagina per pagina |
| **STL, PLY, OBJ** (modelli 3D) | si aprono e si girano con il mouse o con le dita |
| **DICOM** (radiografie, CBCT, risonanze) | si aprono a tutto schermo per consultarli; per la diagnosi usa il programma dell'apparecchio |
| **ZIP di una CBCT** | si scorrono gli strati senza scaricarlo |
| **ZIP con modelli 3D** (STL, PLY, OBJ) | i modelli si aprono insieme, uno per file |
| **DCM di 3Shape** | si conserva e si scarica, ma non si apre qui: chiedi anche il file STL o PLY |

Il programma guarda il **contenuto** del file, non il nome: una pagina web rinominata *foto.jpg* viene rifiutata. Foto, PDF e altre radiografie possono arrivare a 50 MB, i modelli 3D a 300 MB, le CBCT a 1.000 MB: il titolare può cambiare questi limiti. Una scansione può avere fino a 10 file.

Per una risonanza scegli il tipo **Risonanza magnetica**, per un'ecografia **Altro esame per immagini**. Se il tipo che scegli non concorda con quello scritto in un file DICOM, compare un avviso giallo: il programma non lo cambia da solo.

I file grandi si caricano mentre continui a lavorare: [CBCT e file grandi](MANUALE_UTENTE.md#lezione-cbct-file-grandi). Se il file è già in cartella, Oravelys non lo carica una seconda volta.

#### Una scansione in più file

Molti scanner salvano un file per l'arcata superiore, uno per l'inferiore e uno per il morso. Caricali insieme: restano **un solo documento**. Per ogni file scegli che parte è: **Arcata superiore**, **Arcata inferiore**, **Morso** o **Altro**. Il programma non lo indovina dal nome.

#### Guardare un modello 3D

Premi **Apri**, anche su uno ZIP che contiene modelli. Oravelys non confronta i nomi scritti in quei file con il paziente: controlla tu. Puoi girare il modello, spostarlo e ingrandirlo. Nel pannello **Parti** mostri o nascondi un'arcata con l'icona dell'occhio e la rendi trasparente. **Vista iniziale** torna al punto di partenza.

Per vedere le superfici occlusali dell'arcata superiore nascondi l'inferiore e scegli **Dal basso** (*Sotto*, prima della conferma). Per l'inferiore nascondi la superiore e scegli **Dall'alto** (*Sopra*).

Un file 3D non dice da solo qual è il lato destro del paziente. Finché nessuno lo conferma, le viste si chiamano **Lato A** e **Lato B**. Per confermarlo:

1. premi **Conferma l'orientamento**;
2. gira il modello finché lo vedi **di fronte**, come guardando il paziente: i denti superiori puntano verso il basso, gli inferiori verso l'alto; se è storto usa **Raddrizza**;
3. premi **È la vista frontale**.

Attenzione con un'arcata sola: se è capovolta, destra e sinistra si scambiano. Nei **Dati** leggi che parte è. Se non sei sicuro, non confermare.

Da quel momento le viste dicono *Destra del paziente* e *Sinistra del paziente*, e nei dati si legge chi ha confermato e quando. Se è sbagliato, premi **Correggi l'orientamento** e ripeti.

Il modello serve a vedere la **forma**: qui non si valutano l'occlusione né il colore, e non si prendono misure. Aprire un progetto del laboratorio non vale come approvazione.

#### Guardare una radiografia

- **Immagine (JPEG o PNG):** è una *copia per consultazione* e non basta da sola per la diagnosi. L'ingrandimento si ferma ai punti veri dell'immagine: oltre si vedrebbero dettagli che non esistono. Su JPEG e PNG non ci sono comandi per luminosità e contrasto.
- **DICOM:** premi **Apri**. Puoi ingrandire, spostare, regolare **Luminosità e contrasto** e scorrere gli strati, se ce ne sono. Sul bordo leggi sempre che il visore **non è certificato come dispositivo medico**: serve a consultare, non a fare diagnosi. [CBCT e file grandi](MANUALE_UTENTE.md#lezione-cbct-file-grandi) spiega gli strati. Alcuni file DICOM non si aprono: Oravelys lo dice, e puoi scaricarli. Se invece leggi *Le immagini non si vedono in Oravelys*, la visualizzazione è spenta: restano la scheda, le note e lo scarico.
- **Dati del file DICOM:** leggi nome, data di nascita, apparecchio e tipo di esame scritti nel file, e confrontali con il paziente. Se sono diversi compare un **avviso rosso** con i due dati affiancati: controlla che l'esame sia suo e, se non lo è, usa **Annulla documento** con il motivo *Paziente sbagliato*. Se nel file mancano, il programma non può confrontarli e lo scrive.
- **Segna come visto:** lo preme il dentista dopo aver guardato l'esame nel programma dell'apparecchio o, se viene da un altro centro, in un visore certificato. Guardarlo solo in Oravelys non basta. Restano il suo nome e la data. L'igienista vede immagini e dati, ma non può segnarlo come visto.

#### Correggere o annullare

Dal menu con i tre puntini:

- **Modifica** corregge tipo, data, provenienza e gli altri dati, non il file. Il campo **Note** descrive il documento. Ciò che osservi sull'immagine va in [Note sulle immagini](MANUALE_UTENTE.md#lezione-note-sulle-immagini), nel diario o nelle diagnosi;
- **Annulla documento** toglie il documento dall'elenco. Scegli il motivo: *Caricato due volte*, *Paziente sbagliato*, *File sbagliato*, *Non leggibile* o *Altro*, con una nota. Il file **non si elimina**: resta conservato con il motivo, il tuo nome e la data. Se il documento l'ha caricato un altro, dopo non lo puoi rimettere in cartella tu: la finestra te lo dice prima.

Un *Visto* segnato per errore su un esame DICOM o una CBCT si toglie dalla sua scheda, con **Ritira**. Lo fa solo chi l'ha segnato, con un motivo: l'esame torna *Non ancora visto da un dentista*.

Per rimettere in cartella un documento annullato scegli il filtro **Annullati** e premi **Ripristina**, con il motivo. Lo può fare **solo chi l'ha caricato**, anche se l'ha annullato un altro: accanto a ogni documento annullato c'è scritto a chi chiederlo. Se chi l'ha caricato non lavora più nello studio, è un assistente o non è registrato, lo ripristina solo l'**amministratore dello studio**. Un esame, una foto o un referto torna **Da verificare**, con le sue note.

Se hai caricato il file nella cartella di un altro paziente, annullalo lì con *Paziente sbagliato*: se non hai un'altra copia del file, scaricalo prima di annullare. Poi caricalo di nuovo in quella giusta. Poi ricontrolla diagnosi, piano, odontogramma e note scritti nel frattempo: potrebbero basarsi sull'esame sbagliato.

#### Continua con

- [Esami e foto durante la visita](MANUALE_UTENTE.md#lezione-esami-in-seduta): il riquadro in seduta, le foto dal tablet, i dati da verificare.
- [Note sulle immagini](MANUALE_UTENTE.md#lezione-note-sulle-immagini): segnare un punto e scrivere che cosa hai osservato.

#### Da sapere

I file sono conservati **cifrati**: senza passare da Oravelys non si leggono.

Nell'ambiente di prova i documenti di esempio sono **segnaposto** (un PDF e un'immagine sintetica): puoi aprirli, scaricarli e caricarne di tuoi, purché non contengano dati di pazienti veri. Anche una scansione 3D e un file DICOM possono contenere il nome del paziente. Il nome può essere anche impresso nell'immagine o in rilievo sul modello.

#### Prova nel programma

Apri i documenti di *Marco Rossi*, aprine uno a tutto schermo, poi carica una tua immagine come *foto clinica* con la data di oggi.

<a id="lezione-punto-di-vista"></a>

## 1.4 Medico, segreteria o amministratore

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

- **Le schermate e i dati**: ogni ruolo vede le sue voci di menu e riceve solo i suoi dati. La **scheda di seduta** e lo **storico degli episodi** sono clinici; la **registrazione di un nuovo paziente** è di solito della segreteria, ma la possono fare anche i ruoli clinici.
- **Il Copilot**: risponde come la persona scelta. Con un medico è **clinico** (legge anamnesi, odontogramma, piani); con igienista e segreteria è **amministrativo** (agenda, anagrafica, preventivi, fatture, visite di controllo). Lo spiega la lezione [Copilot clinico](MANUALE_UTENTE.md#lezione-copilot-clinico).
- **Con Amministratore** compaiono le Impostazioni, e il server ti riconosce come amministratore del solo studio di prova, o del solo ambiente di prova del tuo studio.

#### Da sapere

La persona porta con sé anche i **permessi** del suo ruolo, come in uno studio vero: con *Segreteria* non arrivano la cartella clinica né le radiografie, e fra i documenti restano solo i consensi e i documenti amministrativi. Quando cambi persona la pagina si riapre con i dati di quel ruolo; se quel ruolo non la vede, torni alla dashboard.

L'anteprima cambia **cosa vedi, cosa puoi fare e come risponde il Copilot**, non **chi firma**: ciò che registri (una seduta, una nota) resta a tuo nome, come ricorda l'avviso **Le registrazioni vanno a nome di …**. In uno studio vero ognuno entra con le proprie credenziali.

#### Prova nel programma

Apri l'agenda, apri **Anteprima ruolo**, scegli **Segreteria** e guarda come cambiano gli appuntamenti mostrati e che compare l'avviso sull'autore. Poi passa a **Amministratore** e apri le Impostazioni dal menu. Torna infine al tuo nome.

<a id="lezione-assistente-poltrona"></a>

## 4.6 L'assistente alla poltrona

*Quali sedute vede, con chi lavora e come farla entrare in una sostituzione.*

L'assistente vede le **sedute in corso** dei medici e degli igienisti con cui lavora: prestazioni previste, allerte ed esami. Non apre la cartella clinica e non legge le note.

**Per:** assistenti alla poltrona, medici, igienisti e titolare.

#### Con chi lavora: lo indica il titolare

In **Impostazioni → Professionisti → Elenco** il titolare o un amministratore seleziona l'assistente e compila **Con chi lavora**:

- **Tutti i medici e gli igienisti della sede**, anche quelli che arriveranno;
- **Solo questi**, scelti dall'elenco.

Nessuna delle due voci è già scelta. Negli studi con la visibilità «per medico», finché nessuno sceglie l'assistente **non vede nessuna seduta**: un avviso in cima all'elenco dice chi manca. Con la visibilità «condivisa» l'assistente vede tutte le sedute in corso e questa scelta non conta ([Agenda e visibilità](MANUALE_UTENTE.md#lezione-impostazioni-agenda)).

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

<a id="lezione-copilot"></a>

## 8.1 Chiedere al Copilot

*Modalità amministrativa e clinica, domande, anteprime e suggerimenti.*

Il **Copilot AI** è l'assistente dello studio: legge i dati di Oravelys e risponde in linguaggio naturale. Prepara anche le modifiche, ma le salva solo dopo la tua conferma.

**Per:** segreteria, medici, igienisti (menu **Copilot AI**). L'assistente alla poltrona non ha il Copilot: nel suo menu la voce non c'è.

#### Le due modalità

| Modalità | Per chi | Cosa legge |
|---|---|---|
| **Amministrativa** | segreteria, igienisti; tutti, se lo studio non ha attivato il clinico | agenda, anagrafica (senza dati sanitari), preventivi, fatture, visite di controllo, magazzino |
| **Clinica** | medici (dentista, ortodontista, chirurgo), se lo studio l'ha attivata | in più anamnesi, allerte, odontogramma, diagnosi, prescrizioni, piani di cura |

La modalità in cui sei è scritta in alto, accanto a **Copilot AI**: *Modalità clinica* o *Modalità amministrativa*. Nell'ambiente di prova la modalità segue la persona scelta nel menu in alto. La modalità clinica ha una sua lezione: [Copilot clinico](MANUALE_UTENTE.md#lezione-copilot-clinico).

#### Cosa chiedergli

- *Quali appuntamenti ho domani?*
- *Trova il primo orario libero per un'igiene con Gentili la prossima settimana.*
- *Quali pazienti sono in attesa di una visita di controllo?*
- *Sposta l'appuntamento di Silvia Conti a giovedì alle 10.*
- *Prepara un preventivo per Marco Rossi con una igiene professionale.*

Sotto la casella di scrittura ci sono domande già pronte.

#### Quando deve cambiare qualcosa

Se la richiesta comporta una modifica (creare, spostare o annullare un appuntamento, un preventivo, una visita di controllo), il Copilot **non la fa da solo**: mostra un'**anteprima** di cosa farà e aspetta la tua conferma (*«sì, conferma»*). Se l'orario chiesto è occupato o fuori dagli slot, propone le alternative invece dell'anteprima.

Vale la visibilità della sede: con «per medico» un medico o un igienista chiede, sposta e prenota solo nella propria agenda, e se chiedi quella di un collega il Copilot te lo dice; con «condivisa» la mostra, con il nome del collega. Anche i pazienti, i preventivi e le visite di controllo sono solo quelli dei pazienti che segui: per gli altri il Copilot risponde *Non trovo questo paziente fra quelli che segui: chiedi alla segreteria.* L'accesso d'urgenza non vale per il Copilot.

Dopo aver prenotato, spostato o annullato un appuntamento, la risposta porta il pulsante **Avvisa** con il nome del paziente: apre la finestra [Avvisa il paziente](#lezione-gestire-appuntamenti) (WhatsApp, e-mail o «non serve»). Se non lo usi, l'avviso resta nella Dashboard.

#### Suggerimenti e cronologia

- Ogni mattina il Copilot prepara **suggerimenti** (per esempio le visite di controllo scadute da contattare): li trovi in alto nella pagina, e puoi usarli o scartarli.
- **Nuova chat** ricomincia da capo; **Cronologia** riapre le conversazioni precedenti.

#### Prova nel programma

Apri il Copilot e chiedigli quali appuntamenti hai domani. Poi chiedigli di spostarne uno e leggi l'anteprima prima di confermare.
