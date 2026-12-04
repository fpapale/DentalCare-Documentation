# Cartella parodontale: #141, prima versione (piano del 03/12/2026)

> Documento di progetto della proposta #141, copia del piano del repository dell'applicazione (`directives/plans/2026-12-03-141-cartella-parodontale-piano.md`). I riferimenti a `ricerche/` e al registro sono file di quel repository. Rilascio in collaudo: versione 0.8.0.

Punto 2b dell'ordine di esecuzione del 03/12/2026. È la richiesta n. 3 del dentista (24/11/2026): il charting parodontale, che oggi manca.

Rilascio previsto: **0.8.0**, funzione nuova di Fase 1, senza AI.

**Stato:** approvato dal committente il 03/12/2026 («Approvo tutto»): le decisioni D1-D11 valgono come proposte. L'approvazione vale anche come via libera alla tabella del team.

**Dentista consulente:** lo sviluppo non aspetta le sue risposte, come per l'odontogramma (indicazione del committente, 03/12). In collaudo vanno le scelte del medico del team; le domande sono nel file delle domande per la dentista consulente, col testo dell'email, riletto dal medico del team (24 domande).

Fonti:
- registro, sezioni `## 141.`, `## 145.`, `## 181.`, `## 139.`, `## 190.` e `## 194.`;
- `ricerche/2026-12-02-parere-clinico-parodontale-odontogramma.md`;
- le domande sull'odontogramma per la dentista consulente, con le risposte della dentista consulente del 03/12;
- `ricerche/2026-12-03-direttive-cliniche-cartella-parodontale.md`: le direttive del medico del team per questo piano, in due parti, con i casi di prova, le domande per la dentista consulente e i quesiti per il legale;
- mockup approvato, nel canvas del committente.

## Decisioni già prese

Non si ridiscutono. Il piano le applica.

- **26/11, committente:**
  - doppia conferma progettata insieme alla #145;
  - classificazione EFP;
  - suggerimento dal CKM solo in Fase 2;
  - denti visti di lato, in un componente separato dalla #139;
  - stadio e grado propongono il piano di cura solo come proposta, mai in silenzio.
- **02/12, committente:** la proposta automatica di stadio e grado esce dalla prima versione, per il rischio «dispositivo medico». La prima versione ha sondaggio, immissione rapida, indici, riepilogo e la classificazione scelta dal dentista.
- **03/12, dentista consulente:**
  - gruppi di tre cifre per dente, separati da uno spazio;
  - dopo l'11 si passa al 21;
  - sanguinamento 0-1-2;
  - recessione e forcazioni facoltative;
  - parole italiane al posto delle sigle inglesi.
- **03/12, medico del team, accettate dal committente:**
  - lo spazio è l'unico comando per cambiare dente;
  - nell'indice di sanguinamento contano sia l'1 sia il 2;
  - un campo vuoto non vale mai 0;
  - le forcazioni non valutate si scrivono come tali;
  - il segno «P» è viola scuro (`#6D28D9`), se la dentista consulente conferma.
- **03/12, direttive del medico per questo piano** (file nelle fonti): sono già dentro le sezioni che seguono.

## Perimetro

**Dentro la prima versione**
- Esame parodontale del paziente:
  - sondaggio su 6 siti per dente;
  - sanguinamento 0-1-2 e suppurazione;
  - recessione facoltativa, con la perdita di attacco calcolata;
  - mobilità, forcazioni e placca su 4 superfici;
  - impianti, con il minimo indispensabile;
  - esame a bocca intera o parziale, per quadranti.
- Immissione rapida da tastiera.
- Prima cartella da carta: trascrizione di un esame fatto altrove o prima del programma.
- Stati e doppia conferma: bozza, da confermare, confermata; restituita, scartata, correzione.
- Riepilogo con gli indici, confronto con un esame precedente, segno «P» sull'odontogramma anatomico, PDF.
- Classificazione EFP/AAP 2017 scelta dal dentista, senza preselezioni, con i dati che la motivano.
- Elenco «Da confermare» per il dentista: è il meccanismo comune alla #145.
- Permessi per ruolo, confine per medico, registro degli accessi, esportazione del tenant.
- Lezione nuova dell'Academy, landing, versione, registro, voce DPIA.

**Fuori**
- Proposta automatica di diagnosi, stadio e grado; suggerimento dal CKM; piano di cura proposto da stadio e grado. Arrivano in Fase 2, dopo il parere regolatorio.
- Odontogramma provvisorio dell'igienista (#145): vedi D3.
- Accesso dell'assistente: vedi D1.
- Dettatura a voce con Gaia (#39).
- Screening PSR/BPE.
- Dentatura decidua e bambini sotto i 12 anni: vedi D6.
- Diagnosi perimplantare strutturata: vedi D7.
- Ingressi di forcazione su denti con radici anomale: nella prima versione basta la nota del dente.
- Destinatario dell'esame inviato («per il dott. X»).
- Sagoma palatale vera; disegni nel PDF.
- Andamento su più esami: la prima versione confronta due esami alla volta.
- Esame parodontale dentro la fotografia dell'episodio. L'esame confermato è già immutabile.
- Consegna al paziente dal programma: il PDF lo scarica e lo consegna il clinico.

## Decisioni da prendere

| # | Decisione | Proposta |
|---|---|---|
| D1 | **Assistente.** Il dentista ha detto che può compilarla l'assistente, ma il suo confine è ancora da decidere (#181) | Nella prima versione l'assistente non apre la cartella parodontale: scrive l'igienista o il dentista. Il campo «trascritto da» c'è già. L'accesso dell'assistente arriva con la decisione sulla #181 |
| D2 | **Chi conferma, quando il titolare è l'unico dentista.** Per il medico conferma solo chi ha un ruolo di odontoiatra (dentista, ortodontista, chirurgo); il solo ruolo di titolare non basta. Oggi però il titolare firma già note e prescrizioni «con riserva», finché la #126 non gli dà un ruolo clinico vero | Confermano i tre ruoli di odontoiatra. Il titolare conferma solo dove è acceso un interruttore di sistema, spento per impostazione predefinita. Si accende in collaudo e in vetrina, dove i dati sono fittizi; mai nella produzione vera prima della #126 e del parere legale. Con l'interruttore acceso valgono le tre condizioni del medico, scritte nella sezione 6 |
| D3 | **#145, odontogramma provvisorio dell'igienista:** stesso rilascio o il successivo | Il successivo. Qui si costruisce il meccanismo comune (stati, regole, elenco «Da confermare») e la #145 lo riusa. La #145 tocca il salvataggio dell'odontogramma, appena cambiato con la 0.7.0 |
| D4 | **Tasti che la dentista consulente non ha ancora confermato:** «+» per 10-15 mm, «\*» per il dente assente, «x» o «/» per il sito non sondato, lo 0 rifiutato nel sondaggio | Vanno in collaudo come proposta, con la legenda accanto al campo. Si cambiano alla sua risposta |
| D5 | **Disegni dei denti nella griglia** | Sì nel collaudo, con le sagome di Advanced Odontogram già nel repository; palatale e linguale specchiate dal vestibolare, con la nota in legenda. Vale il vincolo D3 della #139: su `master` solo dopo la conferma dell'autore e il parere legale (#194). La riga dei disegni si spegne da un punto solo e la griglia dei numeri funziona senza |
| D6 | **Bambini** | Sotto i 12 anni la cartella non si apre e rimanda alle note della seduta. Dai 12 ai 17 si apre con un avviso fisso |
| D7 | **Impianti** | Il minimo: sondaggio, sanguinamento, suppurazione, placca e «impianto mobile». Niente recessione, niente perdita di attacco, niente barra nel disegno. La diagnosi perimplantare va nelle note |
| D8 | **Soglie:** tasca da 4 mm, tasca profonda da 6 mm, mobilità 2, variazione di 2 mm | Parametri di sistema uguali per tutti i tenant (`app.periodontal.*`), non modificabili dalle Impostazioni della sede: «almeno 6 mm» deve voler dire la stessa cosa in ogni PDF e in ogni confronto. Ogni esame salva le soglie con cui è stato letto |
| D9 | **Linguetta nuova nella scheda paziente.** Sarebbero dieci, e già oggi sul tablet escono dal riquadro (#190) | Linguetta «Parodontale» dopo «Odontogramma». Nello stesso rilascio le linguette scorrono in orizzontale dentro la loro barra, che è la prima proposta della #190 |
| D10 | **Dati dimostrativi** | Due esami fittizi su un paziente demo, uno iniziale e una rivalutazione, inseriti dall'applicazione e portati in `install.sql` e nel seme demo. Servono alla lezione dell'Academy e alla vetrina |
| D11 | **Test del frontend.** Oggi non ce ne sono | Le regole dell'immissione rapida stanno in moduli TypeScript puri, provati con `tsc` e `node --test`, senza dipendenze nuove (`npm run test:unit`). È il punto dove un errore sposta le misure sul dente sbagliato |

## Cosa vede chi la usa

### 1. Dove sta

- Linguetta **«Parodontale»** nella scheda paziente, dopo «Odontogramma». La vedono i ruoli clinici; la segreteria no.
- Dentro c'è l'elenco degli esami del paziente, dal più recente per data dell'esame. Ogni riga mostra data, tipo, copertura, stato, chi ha sondato, chi ha confermato e gli indici.
- Un esame non confermato porta l'etichetta **«non confermata»**.
- «Nuovo esame» avvisa se ci sono esami ancora aperti e li elenca. Non blocca.

### 2. Nuovo esame

- **Tipo:** «Esame iniziale», «Rivalutazione dopo terapia», «Controllo o mantenimento». «Esame iniziale» vuol dire prima della terapia; il paziente già trattato altrove si registra come «Controllo o mantenimento».
- **Origine:**
  - «Rilevato in seduta»: la data è oggi, e si indica chi ha sondato;
  - «Trascritto da cartella cartacea o di altro studio»: data dell'esame originale obbligatoria, operatore con «non noto» ammesso, documento allegato consigliato.
- Se la data di inserimento è diversa dalla data dell'esame, si mostrano tutte e due.
- **Quadranti:** tutti e quattro, oppure solo alcuni. Un esame parziale lo dice ovunque: «parziale: quadranti 1 e 4».
- **Fotografia dei denti.** All'apertura l'esame salva lo stato di ogni dente preso dall'odontogramma. Se l'odontogramma cambia dopo, i conteggi di un esame vecchio non cambiano.
  - Impianto nell'odontogramma: impianto.
  - Mancante, estratto, incluso o elemento intermedio di ponte: assente.
  - Tutto il resto: presente.
  - Se gli stati sono più d'uno, vince l'impianto, poi l'assente.
  - I reperti dell'AI non confermati non contano.
  - Terzo molare senza segni: **«da dichiarare»**.
  - Dente deciduo registrato in quella posizione: «da dichiarare».
- **Età.**
  - Sotto i 12 anni la cartella non si apre (D6).
  - Dai 12 ai 17 compare l'avviso fisso «pseudotasche attorno ai denti in eruzione».
  - Se la data di nascita manca, la cartella si apre con l'avviso fisso «Età non nota: data di nascita mancante, controlli per l'età non applicati», in testata e nel PDF.
- Un esame rilevato in seduta chiede prima l'episodio aperto, come le altre scritture cliniche (#67).

### 3. La griglia

Segue il mockup approvato. Le sigle inglesi diventano parole italiane.

- **Fila «Denti da sondare»** sopra la griglia, sempre visibile: 32 caselle precompilate dalla fotografia dei denti. Ogni casella si cambia: presente, assente, impianto. Non è un passo obbligatorio prima di iniziare.
- **Righe di ogni arcata**, dall'esterno verso l'interno:
  - numero del dente;
  - «Forc.» (forcazione, gradi I-III), lato vestibolare;
  - «Rec.» (recessione in mm, + verso la radice);
  - «Sond.» (profondità di sondaggio in mm);
  - «Sang. · Supp.» (sanguinamento al sondaggio 0-1-2, suppurazione);
  - «P. att.» (perdita di attacco, calcolata);
  - disegno vestibolare e disegno palatale o linguale;
  - le stesse righe per il lato palatale o linguale;
  - «Mob.» (mobilità, gradi 0-3) e «Placca».
- I lati si scrivono V, P e L.
- **Tre segni diversi per tre cose diverse:**
  - «·» è il sito ancora vuoto;
  - «–» è il sito non sondato o non valutato;
  - lo 0 è uno 0 scritto da qualcuno.
- **Sondaggio:** fino a 3 mm normale; da 4 mm in grassetto su fondo ambra; da 6 mm in grassetto bianco su fondo rosso. Il colore non è mai l'unica informazione.
- **Perdita di attacco** = sondaggio + recessione. Compare solo dove la recessione è misurata. Se la somma è negativa si mostra 0, con il segno «verifica» sul sito.
- **Disegni** (D5): sagoma di lato per ogni dente, con una barra per sito lunga quanto la tasca.
  - La scala si calcola sulla radice: la distanza disegnata fra giunzione amelo-cementizia e apice vale la lunghezza media della radice di quel dente. La tabella delle lunghezze è nelle direttive del medico.
  - Una barra che supera l'apice disegnato si ferma lì, con il numero.
  - La legenda dice che due tasche di 6 mm su denti diversi hanno barre diverse, perché il disegno mostra quanta radice coprono.
  - Dove la recessione non è misurata il margine è in posizione convenzionale, e la legenda lo dice.
  - Palatale e linguale sono il vestibolare specchiato, e la legenda lo dice.
  - Sugli impianti nessuna barra: solo numeri e segni.
- **Larghezza.** La griglia vuole tutta la larghezza. Sotto la larghezza minima scorre in orizzontale dentro il suo riquadro, mai la pagina. Riepilogo, classificazione e confronto stanno nel pannello di destra da `lg` in su e sotto la griglia negli schermi più stretti.

### 4. Immissione rapida

Un solo campo di testo sopra la griglia. Chi sonda detta, chi scrive digita. La griglia mostra subito i valori, e il dente e il sito attivi sono evidenziati.

**Percorso.** Quattro tratti. Dentro ogni dente i siti si leggono nel verso di marcia: il primo che si incontra è il primo che si scrive.

| Tratto | Denti | Siti di ogni dente |
|---|---|---|
| 1 · Vestibolare superiore | 18 → 28 | 18-11: distale, centrale, mesiale. 21-28: mesiale, centrale, distale |
| 2 · Palatale superiore | 28 → 18 | 28-21: distale, centrale, mesiale. 11-18: mesiale, centrale, distale |
| 3 · Vestibolare inferiore | 48 → 38 | 48-41: distale, centrale, mesiale. 31-38: mesiale, centrale, distale |
| 4 · Linguale inferiore | 38 → 48 | 38-31: distale, centrale, mesiale. 41-48: mesiale, centrale, distale |

I denti assenti si saltano da soli. Nel giro della recessione si saltano anche gli impianti. In un esame parziale ogni tratto contiene solo i denti dei quadranti scelti.

**Giri.** Sondaggio, sanguinamento, recessione: ognuno percorre i quattro tratti. Un selettore mostra per ogni giro e tratto lo stato: non iniziato, in corso, completo.

**Cosa si scrive.** Un gruppo per dente, i gruppi separati da uno spazio.

| Giro | Si scrive | Vuol dire |
|---|---|---|
| Sondaggio | `445` | tre siti, 4, 4 e 5 mm |
| | `3+24` | 3, 12 e 4 mm: «+» e una cifra da 0 a 5 fanno 10-15 mm |
| | `4x5` oppure `4/5` | sito centrale non sondato |
| | `xxx` | dente presente, non sondato |
| | `*` oppure `m` | dente assente in bocca |
| Sanguinamento | `010` | tre siti, valori 0, 1 o 2 |
| | `0` | come `000` |
| | `x` | dente non valutato |
| Recessione | `210` | tre siti in mm |
| | `2-13` | 2, −1 e 3: il «-» sta davanti alla cifra |
| | `000` | margine sulla giunzione nei tre siti |
| | `x` | recessione non misurata sul dente |

**Regole.**
- Si cambia dente solo con lo spazio. «445545» senza spazio è rifiutato.
- Un gruppo sbagliato si ferma lì, con il messaggio. Non scrive nulla e non lascia passare i gruppi che seguono: così nessuna misura slitta sul dente vicino.
- **Sondaggio.** Lo 0 è rifiutato: «Il sondaggio va da 1 a 15 mm. Sito non sondato: x». «+6»…«+9» sono rifiutati.
- **Sanguinamento.** Un valore su un sito non sondato fa rifiutare il gruppo: «17 centrale: sito non sondato».
- **Recessione.**
  - Il «+» è rifiutato: «Nella recessione il + non serve: 2 = 2 mm verso la radice. Da 10 mm in su: riquadro del dente.»
  - Lo «0» da solo è rifiutato: ogni 0 è una misura e si scrive sito per sito.
  - Un valore su un sito non sondato fa rifiutare il gruppo.
  - Accanto al campo c'è scritto «+ = margine verso la radice».
  - Al primo valore negativo dell'esame compare un avviso, una volta sola: «negativo = margine sopra la giunzione; una recessione si scrive senza segno». Si chiude con «I valori negativi sono corretti».
- **«\*» è un comando.** Chiuso con lo spazio, il dente passa fra gli assenti dell'esame e si salta anche nei tratti e nei giri successivi. In griglia la sua colonna diventa grigia e barrata. Nasce una segnalazione per il dentista. L'odontogramma non cambia. «Annulla» rimette il dente e ritira la segnalazione. Se il dente ha già misure, il comando è rifiutato.
- **Fila dei prossimi denti** sopra il campo, con il dente attivo evidenziato e i saltati in grigio.
- **Fine tratto.** Compare «16 gruppi per 16 denti: tratto completo», oppure l'avviso con i conti che non tornano. Finito un tratto di sondaggio, Invio accetta la proposta di passare al sanguinamento dello stesso tratto; scegliere un altro tratto la scarta.
- **Frecce e clic.** Le frecce spostano il cursore nel testo e la griglia segue. Un clic su una casella della griglia porta il cursore su quel sito.
- **Salvataggio.** I gruppi validi si salvano da soli dopo un secondo, e a ogni Invio o cambio di tratto. Una riga dice «Salvato alle 10:42», «Da salvare» oppure «Non salvato: riprova». Nessun dato clinico resta nella memoria del browser.

### 5. Il riquadro del dente

Si apre dal numero del dente.

- **Stato del dente nell'esame:** presente, assente, impianto. Nota facoltativa, per esempio «radice da estrarre».
- **Mobilità** 0-3, oppure non valutata.
- **Forcazioni,** ingresso per ingresso: I, II, III, oppure «0 = nessuna forcazione rilevabile», sempre scritto a mano.
  - Molari superiori: vestibolare, mesiale, distale.
  - Molari inferiori: vestibolare, linguale.
  - Primo premolare superiore: mesiale, distale.
  - Gli altri denti non hanno ingressi; le radici anomale si scrivono nella nota.
- **Placca** sulle 4 superfici: con placca, pulita, non valutata. Nella griglia un clic sul quarto di cerchio segna la placca.
- **Suppurazione:** si segna solo dove c'è, su un sito sondato. Il programma non scrive mai «assente».
- **Recessione** da −9 a +15, sito per sito.
- **Impianto:** «impianto mobile» sì, no, non valutato. Recessione e perdita di attacco sono disattivate.

**Comandi di massa, sempre espliciti.** Il dialogo dice quanti valori scrive e su quali denti, e il registro tiene chi l'ha dato. Gli impianti restano fuori.
- «Segna le altre superfici come pulite»: chiude il giro della placca.
- «Mobilità 0 sugli altri denti presenti».

### 6. Stati e doppia conferma

| Stato | Cosa vuol dire |
|---|---|
| Bozza | In compilazione. La vedono i clinici, con «non confermata» |
| Da confermare | Inviata al dentista. Ancora «non confermata» |
| Confermata | Chiusa. Non si modifica più |
| Restituita | Il dentista l'ha rimandata a chi l'ha preparata, con il motivo. Torna bozza |
| Scartata | Abbandonata, con il motivo. Resta in archivio |

- **Chi prepara:** dentista o igienista. Chi scrive al posto di chi sonda risulta come «trascritto da».
- **Chi conferma:** i ruoli di odontoiatra. Il rifiuto lo dà il server, non solo l'interfaccia.
- **Il titolare** conferma solo con l'interruttore di D2 acceso, e a tre condizioni:
  - nel suo profilo ci sono albo e numero di iscrizione;
  - la finestra di conferma mostra la dichiarazione «Confermo come odontoiatra iscritto all'Albo degli Odontoiatri di …, n. …», e il testo si salva nell'esame, non come rimando al profilo;
  - ogni modifica di albo e numero nel profilo registra chi l'ha fatta e quando.
- Albo e numero di chi conferma compaiono nel PDF, per tutti i ruoli.
- **Controlli prima dell'invio.** Bloccano:
  - un dente ancora «da dichiarare»;
  - un sito senza valore su un dente presente o su un impianto compreso nell'esame: va scritto un numero oppure «x».

  Non bloccano, ma il riepilogo li dichiara: sanguinamento non valutato, recessione non misurata, forcazioni non valutate, placca con il giro non completato.
- Gli stessi controlli si ripetono alla conferma, perché nel frattempo i valori possono cambiare.
- **Il dentista che ha sondato conferma direttamente,** ma passa dagli stessi controlli e dallo stesso riepilogo.
- **Prima di confermare** il dentista vede: i controlli, lo stato di ogni giro, la nota per il dentista e le differenze dall'odontogramma, con il collegamento per aggiornarlo a mano. Non esiste «conferma tutte».
- **In «Da confermare» il dentista può correggere un valore.** Ogni valore cambiato tiene autore e valore precedente, e lo storico si vede.
- **Finché non è confermata** non c'è il confronto, non c'è la «P» sull'odontogramma, e il PDF esce solo con la filigrana «Bozza non confermata».
- **Correggi.** Serve per gli errori di quel giorno e chiede il motivo.
  - La apre il dentista, oppure l'igienista che ha sondato. Conferma sempre il dentista.
  - Nasce la versione 2. La versione 1 resta valida, con «correzione in corso», finché la 2 non è confermata. Poi mostra «sostituita dalla versione 2».
  - Data dell'esame e operatore non si cambiano. Misure nuove fanno un esame nuovo.
  - Nulla viene cancellato.

### 7. Classificazione

La sceglie il dentista. Niente è preselezionato e nessun testo deriva dai dati.

- Si salva insieme alla conferma oppure dopo, mai su misure non confermate.
- La conferma non la richiede: un esame confermato senza classificazione mostra «classificazione non espressa».
- **Diagnosi principale, una sola:**
  - Salute parodontale (su parodonto integro, su parodonto ridotto);
  - Gengivite indotta da placca (localizzata, generalizzata);
  - Parodontite (stadio I-IV, grado A-C, estensione: localizzata, generalizzata, molare-incisivo);
  - Malattia parodontale necrotizzante;
  - Parodontite come manifestazione di malattia sistemica, con una nota;
  - Altra diagnosi, con una nota.
- **Stadio, grado ed estensione:** ognuno va scelto a mano, oppure si sceglie «non determinato». Un campo vuoto non si salva.
- **Stato nei controlli:** stabile, in remissione, instabile, non determinato. Compare con «Parodontite» negli esami di rivalutazione e di controllo, e lì la scelta è obbligatoria per salvare la classificazione. Nell'esame iniziale non compare.
- **Condizioni associate,** zero o più, con il dente facoltativo: ascesso parodontale, lesione endo-parodontale, recessione gengivale o condizione mucogengivale, trauma occlusale, nota.
- Ogni classificazione ha autore e data propri, distinti da quelli delle misure. Una classificazione nuova non cancella la precedente.
- Dopo una correzione la classificazione non passa da sola alla versione nuova: il dentista la conferma o la aggiorna.

**Dati per la classificazione.** Facoltativi, «non noto» finché nessuno scrive, nessuna precompilazione, collegamento all'anamnesi.
- Perdita ossea radiografica massima in %, con il dente e la data della radiografia. La scrive solo l'odontoiatra.
- Denti persi per parodontite. Li scrive solo l'odontoiatra.
- Fumo: mai, ex, attuale, non noto; sigarette al giorno. Ogni ruolo clinico.
- Diabete: no, sì, non noto; HbA1c con unità e data. Ogni ruolo clinico.
- Si possono scrivere anche dopo la conferma, perché le radiografie arrivano dopo. Ogni salvataggio registra autore e ora, e la cronologia mostra campo per campo il valore precedente.
- Una classificazione salvata conserva i dati con cui è stata fatta. Se cambiano dopo, la testata dice «dati modificati dopo la classificazione del …».

### 8. Riepilogo, confronto, segno «P», PDF

**Riepilogo.** Lo calcola il server. Indici e conteggi valgono solo sui denti naturali.
- Siti sondati: n su N previsti.
- Indice di sanguinamento %, con il numero dei siti. Si calcola sui tratti con il giro chiuso; se non sono tutti, porta «parziale».
- Indice di placca %: compare solo a giro chiuso. Altrimenti «giro non completato: 14 con placca, 30 pulite, 52 non valutate».
- Siti con sondaggio di almeno 4 mm e di almeno 6 mm; siti di almeno 4 mm con sanguinamento.
- Sondaggio massimo, con il dente.
- Perdita di attacco interdentale massima, con quanti siti hanno la recessione misurata. Se nessuno: «non calcolabile».
- Siti con suppurazione: «su n siti» oppure «nessun sito segnato».
- Forcazione massima; denti con mobilità di almeno 2; denti presenti.
- **Impianti in un blocco a parte, in numeri e non in percentuale:** «Impianti: sanguinamento su 3 siti di 24 sondati; almeno 6 mm: 1 sito (36); suppurazione: nessun sito segnato». Sotto, l'elenco degli impianti con sanguinamento o suppurazione.
- Niente sondaggio medio.
- Un esame parziale scrive «parziale: quadranti 1 e 4, n siti» e non si chiama «a bocca intera».

**Confronto.**
- **Esame proposto:** il più recente esame confermato e anteriore che comprende tutti i quadranti dell'esame attuale. Se nessuno li comprende, il più recente anteriore, con la dicitura sui siti comuni.
- **Scelta a mano:** il dentista può scegliere un altro esame da un elenco con data, tipo, copertura e origine. Il titolo dice sempre con quale esame si confronta.
- Variazioni di almeno 2 mm, con il segno: «+2» più profonda, «−3» migliorata. Prima i peggioramenti.
- Solo sui siti sondati in tutti e due gli esami.
- Gli indici si mettono accanto solo a pari copertura.
- Impianti in una sezione a parte. Se chi ha sondato è diverso, lo dice.

**Segno «P»** sull'odontogramma, solo nella vista anatomica.
- Compare sul dente con un sito di almeno 6 mm o con mobilità di almeno 2; sull'impianto con un sito di almeno 6 mm o «impianto mobile».
- Vale l'ultimo esame confermato che comprende quel dente, con la data nel titolo: «26: sondaggio 7 mm (mesio-palatale), esame del 12/03/2026; non sondato nell'esame parziale del 05/06/2026».
- Sparisce se l'odontogramma segna il dente assente.
- Viola scuro, con la sua voce in legenda.

**PDF.** Griglia dei numeri, senza disegni.
- Testata con sede, paziente, data e tipo dell'esame, origine, versione, chi ha sondato, chi ha confermato con albo e numero.
- Stato di ogni giro: «Recessione: non misurata», «Forcazioni: non valutate», «Placca: giro non completato». Sulla carta un campo vuoto si leggerebbe come 0.
- Riepilogo, classificazione con autore e data propri oppure «classificazione non espressa», dati per la classificazione.
- Legenda: segno della recessione, sanguinamento 0-1-2 («significato in attesa di conferma» finché la dentista consulente non lo definisce), «–» = non sondato, soglie usate.
- Paziente e data su ogni pagina, «pagina x di y».
- Le versioni sostituite si stampano a richiesta.

## Doppia conferma: il disegno comune con la #145

La cartella parodontale e l'odontogramma provvisorio dell'igienista sono lo stesso caso: qualcuno prepara, il dentista conferma. Si costruisce una volta sola.

**Regole comuni**
- Stessi stati e stesse parole: bozza, da confermare, confermata, restituita, scartata.
- Stessa regola su chi prepara e chi conferma (D2), applicata dal server.
- Ogni atto preparato ha una «nota per il dentista».
- Un atto non confermato non produce effetti: per la cartella parodontale niente «P» e niente confronto; per la #145 l'odontogramma confermato non cambia.
- Ogni conferma registra autore, data e ora. Chi conferma vede prima il riepilogo. Non esiste «conferma tutte».

**Elenco «Da confermare»**
- Sul cruscotto del dentista: «Da confermare (n)», con il collegamento all'elenco.
- L'elenco mostra paziente, tipo di atto, data della seduta, chi ha preparato e da quanti giorni aspetta. Non ha un destinatario: l'esame lo vede ogni odontoiatra della sede che vede quel paziente. Rispetta il confine per medico.
- Per chi prepara: «Restituite (n)», con il motivo.
- Dietro c'è un solo servizio con più fonti. Oggi la fonte è la cartella parodontale; la #145 aggiunge la sua, senza toccare cruscotto ed elenco.

**Cosa resta alla #145**
- La bozza dell'odontogramma: una sola aperta per paziente, come una sola correzione aperta per esame.
- Le segnalazioni della cartella parodontale, per esempio «17 assente in bocca, presente nell'odontogramma»: oggi sono un avviso con il collegamento all'odontogramma. Con la #145 diventano una modifica provvisoria già pronta da confermare.

## Modello dei dati

Tabelle nuove nello schema del tenant, **per sede** (`clinic_id`). Le crea all'avvio un passo nuovo di `patchSchema`, come le note firmate; nessuna patch manuale. Nessuna colonna cifrata, come diario e odontogramma.

**`periodontal_exams`**, una riga per versione di un esame.

| Gruppo | Colonne |
|---|---|
| Identità | `id`, `clinic_id`, `patient_id`, `episode_id` |
| Versioni | `exam_group_id`, `version`, `supersedes_id`, `correction_reason`, `superseded_by_id`, `superseded_at` |
| Esame | `exam_date`, `exam_type` (`initial`, `reevaluation`, `maintenance`), `origin` (`chairside`, `transcribed`), `original_operator`, `source_document_id` |
| Completezza | `scope_quadrants`; i siti sondati si contano, non si salvano |
| Stato | `status` (`draft`, `pending`, `confirmed`, `discarded`), `revision` |
| Persone | `created_by`, `probed_by`, `transcribed_by` |
| Passaggi | `submitted_at/by`, `returned_at/by`, `return_reason`, `discarded_at/by`, `discard_reason` |
| Conferma | `confirmed_at/by`, `content_hash`, `confirmed_register`, `confirmed_register_number`, `confirmation_statement` |
| Testi | `notes`, `note_for_dentist` |
| Avvisi | `recession_sign_ack_at/by` |
| Soglie | `pocket_mm`, `deep_pocket_mm`, `mobility_flag`, `change_mm` |

**`periodontal_exam_teeth`**, 32 righe per esame: `exam_id`, `clinic_id`, `tooth_fdi`, `status` (`present`, `absent`, `implant`, `undeclared`), `odontogram_state` (la fotografia), `note`, `mobility`, `implant_mobile`, `furcation_v/o/m/d`, `plaque_v/o/m/d`.

**`periodontal_exam_sites`**, fino a 6 righe per dente: `exam_id`, `clinic_id`, `tooth_fdi`, `site` (`VD`, `VC`, `VM`, `OD`, `OC`, `OM`), `not_probed`, `probing_depth` (1-15), `bleeding` (0-2), `bleeding_not_assessed`, `suppuration` (solo vero, oppure vuoto), `recession` (da −9 a 15).

**`periodontal_exam_value_changes`**, sola aggiunta: i valori cambiati mentre l'esame è «Da confermare», con campo, valore precedente, valore nuovo, autore e ora.

**`periodontal_exam_risk_data`**, sola aggiunta, legata al gruppo dell'esame: una riga per salvataggio dei dati per la classificazione, con autore e ora. Vale l'ultima.

**`periodontal_classifications`**, sola aggiunta, legata alla versione confermata: diagnosi, sottovoci, stadio, grado, estensione, stato nei controlli, nota, condizioni associate (JSON), la riga dei dati usati (`risk_data_id`), autore e ora.

**`providers`**, due colonne nuove: `register_updated_at`, `register_updated_by`.

**Regole nel database**
- Vuoto vuol dire «non valutato» in ogni colonna di misura. Nessun valore predefinito.
- `CHECK` su ogni intervallo e su ogni elenco di valori. Gli ingressi di forcazione ammessi per dente li controlla il service.
- Una sola versione aperta per esame: indice unico parziale su `exam_group_id` per `draft` e `pending`.
- **Trigger di guardia,** sul modello delle note firmate:
  - nessuna riga si cancella, in nessuna tabella;
  - un esame `confirmed` o `discarded` non si modifica; fa eccezione il solo segno «sostituita da», scritto una volta;
  - denti e siti si scrivono solo se l'esame è `draft` o `pending`;
  - le tre tabelle di sola aggiunta rifiutano modifica e cancellazione.
- Chiavi esterne composte con `clinic_id`, `ON DELETE RESTRICT`, nell'elenco di `ReferentialIntegrity`.
- Alla conferma si calcola l'impronta del contenuto (`content_hash`), come per le note.

**Valori calcolati, mai salvati:** perdita di attacco, indici, riepilogo, confronto, segno «P». Li calcola il server dai dati immutabili e dalle soglie salvate nell'esame.

## API

Base: `/api/patients/{patientId}/periodontal-exams`. Tipi, corpi delle richieste ed errori, campo per campo, sono in `2026-12-03-141-contratto-api.md`.

| Metodo | Percorso | Cosa fa |
|---|---|---|
| GET | `` | Elenco degli esami |
| POST | `` | Nuovo esame, con la fotografia dei denti |
| GET | `/markers` | Segni «P» per l'odontogramma |
| GET | `/{examId}` | Esame completo: testata, denti, siti, stato dei giri, controlli, riepilogo, confronto proposto, classificazione, permessi |
| PATCH | `/{examId}` | Testata |
| PUT | `/{examId}/values` | Valori di siti e denti. Tutto o niente |
| POST | `/{examId}/fill/plaque-clean` | «Segna le altre superfici come pulite» |
| POST | `/{examId}/fill/mobility-zero` | «Mobilità 0 sugli altri denti presenti» |
| POST | `/{examId}/submit` | Invia per la conferma |
| POST | `/{examId}/return` | Restituisce, con il motivo |
| POST | `/{examId}/confirm` | Conferma, con la classificazione facoltativa |
| POST | `/{examId}/discard` | Scarta, con il motivo |
| POST | `/{examId}/corrections` | Apre la versione di correzione, con il motivo |
| POST | `/{examId}/classifications` | Classificazione nuova |
| PUT | `/{examId}/risk-data` | Dati per la classificazione |
| GET | `/{examId}/comparison?with={altroEsame}` | Confronto con un esame scelto, più l'elenco degli esami confrontabili |
| GET | `/{examId}/pdf` | PDF |
| GET | `/api/clinical-confirmations/pending` | Elenco «Da confermare» e «Restituite» |

**Contratto**
- Ogni scrittura manda `expectedRevision`. Se l'esame è cambiato nel frattempo: 409 `PERIO_EXAM_CHANGED`, «La cartella è stata modificata nel frattempo: ricarica».
- `PUT /values` riceve un elenco di `{toothFdi, site, field, value}`. Il valore è una stringa oppure `null`, che svuota. Campi dei siti: `probing` (`"1"`…`"15"`, `"x"`), `bleeding` (`"0"`…`"2"`, `"x"`), `suppuration`, `recession`. Campi dei denti (senza `site`): `status`, `note`, `mobility`, `implant_mobile`, `furcation_v/o/m/d`, `plaque_v/o/m/d`.
- Un valore non valido rifiuta tutta la richiesta: 400 con l'elenco degli errori, dente per dente.
- Le scritture rispondono con `revision`, stato dei giri, controlli e riepilogo.
- `PATCH` porta anche la presa d'atto dell'avviso sul segno della recessione.
- Altri errori: 403 per il ruolo; 404 se il paziente non è visibile; 409 `PERIO_EXAM_NOT_EDITABLE`, `PERIO_CHECKS_FAILED` con l'elenco, `PERIO_CORRECTION_OPEN`, `PERIO_UNDER_AGE`.
- I permessi arrivano dal server nell'esame (`canEdit`, `canSubmit`, `canConfirm`, `canReturn`, `canDiscard`, `canCorrect`, `canClassify`, più il motivo del rifiuto della conferma), come `canSign` nel diario.

## Permessi, confine per medico e registro degli accessi

| Azione | Dentista, ortodontista, chirurgo | Igienista | Titolare | Assistente, segreteria |
|---|---|---|---|---|
| Leggere | Sì | Sì | Sì | No |
| Preparare, inviare; fumo, diabete, HbA1c | Sì | Sì | Sì, come oggi per il resto della cartella | No |
| Perdita ossea radiografica, denti persi per parodontite | Sì | No | Come la conferma | No |
| Restituire | Sì | Solo ritirare la propria | Come la conferma | No |
| Confermare, classificare | Sì | No | Solo con D2 | No |
| Scartare | Sì | La propria | Come la conferma | No |
| Aprire una correzione | Sì | Se ha sondato lei | Come la conferma | No |

- **Ruolo:** le regole di `SecurityConfig` nascono dal catalogo, per i ruoli clinici. Le regole più strette stanno nel service (`PeriodontalExamRules`), come per le note: un rifiuto finisce nel registro come accesso negato.
- **Confine per medico (#24):** tutti i percorsi stanno sotto `/api/patients/{patientId}/…` e sono nel catalogo, quindi `PatientScopeInterceptor` li copre senza altro codice. L'elenco «Da confermare» filtra i pazienti visibili nel service.
- **Autore:** sempre dal token (`AccessScopeService.authorProviderId()`), mai dal client.
- **Registro degli accessi:** risorsa nuova `PERIODONTAL_EXAM`. Letture dal filtro; creazione, modifica dei valori, invio, restituzione, conferma, scarto, correzione, classificazione e comandi di massa dal service, nella stessa transazione. Nel registro vanno nomi dei campi e conteggi, mai i valori clinici.
- **Paziente cancellato:** `periodontal_exams` entra fra le tabelle che rendono «clinico» un paziente, così la segreteria non lo cancella.
- **Esportazione del tenant e della sede:** le sei tabelle entrano in tutti e due i percorsi di `TenantExportService`.
- **Reset demo:** le tabelle con i trigger entrano fra quelle protette di `DemoSeedService`.

## Task

Percorsi: `BE` = `backend/src/main/java/com/dentalcare`, `FE` = `frontend/src/app`.

### T1 — Schema e liste (backend)

- `BE/service/periodontal/PeriodontalSchema.java`: tabelle, vincoli, indici e trigger in un blocco solo, come `ClinicalNoteSchema`.
- Passo `"periodontal exams"` in `EstimateSchemaInitializer.patchSchema`, prima delle viste e dopo `clinical_episodes`. Le due colonne di `providers` vanno nel passo delle colonne di `providers`.
- `ReferentialIntegrity.TENANT_FOREIGN_KEYS` e lo specchio `ReferenceTables.EXPECTED`.
- `PatientDeletionService.CLINICAL_DATA_TABLES`, più il valore nel test `PatientSoftDeleteTest`.
- `DemoSeedService.PROTECTED_IN_TRUNCATE`.
- Proprietà in `application.properties`: `app.periodontal.pocket-mm=4`, `deep-pocket-mm=6`, `mobility-flag=2`, `change-mm=2`, `min-age-years=12`, `adolescent-until-years=17`, `owner-confirm=false`.
- **Test:** `PeriodontalSchemaPgTest` (vincoli e ogni regola dei trigger), `EstimateSchemaInitializerPeriodontalTest` (schema esistente e schema nuovo), `DemoSeedPeriodontalResetPgTest`; restano verdi `ReferentialIntegrityPgTest` e `EstimateSchemaInitializerNewSchemaTest`.

### T2 — Regole e calcoli (backend, senza database)

In `BE/service/periodontal/`, classi pure:
- `PeriodontalTeeth`: denti, siti, tratti, ingressi di forcazione per dente, stato dall'odontogramma.
- `PeriodontalValueValidator`: intervalli e regole per campo. Sanguinamento, suppurazione e recessione solo su un sito sondato; niente recessione sugli impianti; niente misure su un dente assente.
- `PeriodontalChecks`: controlli dell'invio e stato dei giri.
- `PeriodontalSummaryCalculator`, `PeriodontalComparisonCalculator`, `PeriodontalMarkers`.
- `PeriodontalExamRules`: chi può fare cosa in ogni stato, e i permessi mostrati.
- `PeriodontalExamHash`.
- **Test:** uno per classe. I casi di prova 3, 6, 7, 8, 9, 10, 11, 14 e 15 diventano test con gli stessi numeri.

### T3 — Service, controller, catalogo (backend)

- `PeriodontalExamService`, `PeriodontalExamReader`, `PeriodontalExamController`, DTO in `BE/dto/periodontal/`.
- `PeriodontalExamConflictException` e la sua voce in `GlobalExceptionHandler`.
- `AuditResourceType.PERIODONTAL_EXAM`; voci in `ClinicalPathCatalog`; controller in `ClinicalPathCatalogTest.CLINICAL_CONTROLLERS`.
- Fotografia dei denti da `tooth_conditions`; età da `PatientService`; episodio da `EpisodeService.findOpenEpisodeId`; date in `Europe/Rome`.
- `ProviderService.updateBilling`: quando cambiano albo o numero scrive `register_updated_at/by`.
- `TenantExportService`: i due percorsi, i conteggi e il testo del README dell'archivio.
- **Test:** `PeriodontalExamServicePgTest` (ciclo intero, versioni, storico dei valori, 409 sulla revisione, conferma del titolare con l'interruttore spento e acceso), `PeriodontalExamControllerTest`, `TenantExportPeriodontalPgTest`; restano verdi `ClinicalPathCatalogTest`, `ClinicalAccessMatrixTest` e `PatientScopeInterceptorPgTest`.

### T4 — PDF, segni «P», elenco «Da confermare» (backend)

- `PeriodontalExamPdfService`, con `openhtmltopdf` come le fatture: HTML a tabelle, A4 orizzontale, intestazione e «pagina x di y» su ogni pagina, filigrana per le bozze. Solo caratteri Latin-1: «almeno 4 mm» e non «≥ 4 mm».
- `PendingConfirmationSource`, `PeriodontalPendingSource`, `ClinicalConfirmationService`, `ClinicalConfirmationController`: fuori dal catalogo, con la regola scritta a mano come l'elenco delle note da firmare.
- **Test:** `PeriodontalExamPdfServiceTest` (testo estratto: stato dei giri, filigrana, nessuno «0» dove il dato è vuoto), `ClinicalConfirmationServicePgTest` (confine per medico).

### T5 — Regole dell'immissione rapida (frontend, TypeScript puro)

In `FE/shared/periodontal/`, senza import di Angular:
- `perio-path.ts`: tratti, denti di un tratto dato lo stato dei denti e il giro, verso dei siti;
- `perio-entry.ts`: lettura del testo, scrittura del testo dai valori, comando «\*», posizione del cursore;
- `perio-labels.ts`: nomi per esteso e forme brevi.
- `frontend/tsconfig.unit.json` (uscita in `out-tsc/unit`) e script `test:unit`.
- **Test** in `frontend/tests/unit/periodontal/`: i casi di prova 1, 2, 3, 4, 5 e 7; andata e ritorno testo ↔ valori su tutti i tratti e i giri; gruppo in più o in meno; esame parziale; impianti saltati nella recessione.

### T6 — Scheda, griglia, immissione (frontend)

- `FE/core/models/periodontal.model.ts` e `FE/core/services/periodontal.service.ts`. I campi vuoti non arrivano nel JSON: nei modelli sono facoltativi.
- `FE/features/pazienti/parodontale-tab/`: scheda con elenco ed esame aperto, dialogo «Nuovo esame», fila «Denti da sondare», griglia, campo dell'immissione rapida, riquadro del dente.
- Linguetta in `paziente-detail`, nei quattro punti; barra delle linguette scorrevole (D9).
- Salvataggio automatico con `expectedRevision`, stato del salvataggio, avviso all'uscita con modifiche non salvate.

### T7 — Stati, classificazione, riepilogo (frontend)

- Barra delle azioni con i dialoghi di invio, restituzione, conferma in due passi, scarto e correzione.
- Modulo della classificazione e modulo dei dati per la classificazione.
- Riepilogo, confronto con la scelta dell'esame, storico dei valori, differenze dall'odontogramma.
- Pannello di destra con `LayoutService`; le stesse sezioni sotto la griglia sugli schermi stretti.
- Scarico del PDF.

### T8 — Disegni (frontend)

- `perio-drawing-row`: sagome con `<image>`, barre e margine in SVG nostro. Niente `innerHTML`.
- `perio-scale.ts`: scala sulla radice, con la tabella delle lunghezze. Test unitario sulla scala.
- Prima del codice i valori della tabella si verificano sulla fonte citata dal medico.
- Un solo punto di configurazione spegne la riga.

### T9 — Segno «P», cruscotto, elenco (frontend)

- «P» nella vista anatomica: campo nella geometria, nel modello della colonna e nel disegno, come il segno «AI». Voce in legenda.
- Riquadro «Da confermare» e «Restituite» sul cruscotto; pagina `da-confermare` con la sua rotta.

### T10 — Rilascio

Vedi «Rilascio».

## Casi di prova

I 15 casi del medico sono i criteri di accettazione. Stanno nel file delle direttive, sezione E; il caso 9 vale nella forma corretta della seconda parte.

| Casi | Dove si provano |
|---|---|
| 1, 2, 4, 5 | Test unitari dell'immissione rapida (T5) |
| 3, 7 | T5 per la lettura, T2 per gli indici |
| 6 | T2 (stato dall'odontogramma, controlli) e T3 (fotografia) |
| 8, 9, 10 | T2 |
| 11, 12, 13, 14 | T3 (service e permessi), T4 (PDF con filigrana) |
| 15 | T2 (confronto, segno «P») e T3 (età) |

In più, prova a vista in sviluppo: larghezze 768, 1024, 1280 e 1440 px, tema chiaro e scuro, esame intero e parziale, tastiera e tastierino numerico.

## Team

Si esegue con `/dentalcare-deploy-team`, con il medico nel team. L'approvazione del piano vale come via libera a questa tabella.

| Ondata | Task | Agente | Modello | Dipende da |
|---|---|---|---|---|
| 0 | Direttive per gli implementatori: già scritte, in due parti. Resta la verifica della tabella delle radici | `odontoiatra` | opus | — |
| 1 | T1 | `backend-dev` | fable | — |
| 1 | T2 | `backend-dev` | fable | — |
| 1 | T5 | `frontend-dev` | fable | — |
| 2 | T3 | `backend-dev` | fable | T1, T2 |
| 2 | T6 | `frontend-dev` | fable | T5 e il contratto di questo piano |
| 3 | T4 | `backend-dev` | sonnet | T3 |
| 3 | T7 | `frontend-dev` | sonnet | T6 |
| 4 | T8 | `frontend-dev` | fable | T6, ondata 0 |
| 4 | T9 | `frontend-dev` | sonnet | T4 |
| 5 | QA: build, test, casi di prova, prova a vista | `reviewer` | sonnet | tutto |
| 5 | Parere clinico finale | `odontoiatra` | opus | QA |
| 6 | Revisione finale, con il parere del medico | `reviewer` | opus | ondata 5 |

- Ogni agente lavora in un clone suo, su un ramo che parte da quello del piano. Backend e frontend non toccano gli stessi file.
- Le correzioni con effetto clinico passano dal medico prima di essere applicate.
- Una sola revisione Opus, alla fine.
- Ramo di lavoro `feat/141-cartella-parodontale`, da `origin/staging`. Prima del push si riallinea su `staging`.

**Se serve tagliare,** escono per ultimi e in quest'ordine: i dati dimostrativi (D10), la riga dei disegni (T8). Il medico accetta la sola griglia in un collaudo intermedio, non come versione rilasciata senza l'assenso della dentista consulente.

## Rilascio

- **Versione 0.8.0** in `branding.config.ts`, `package.json`, `?v=` di `index.html` e `manifest.webmanifest`, `APP_VERSION` dei due `docker-compose`. Se nel frattempo esce un'altra versione, la prima libera.
- **Interruttore del titolare** (D2): acceso con una variabile d'ambiente nei `docker-compose` di collaudo e di vetrina, spento altrove.
- **Voce in testa a `directives/versioni.md`,** con le sezioni Funzioni, Landing, Academy, Registri, Configurazione.
- **Landing,** sezione «Funzioni presenti e future»:
  - in «Funzioni presenti», gruppo Clinica, entra «Cartella parodontale: sondaggio, indici, confronto e PDF»;
  - in «Funzioni future», la riga «Charting parodontale ed esame obiettivo strutturato» diventa «Esame obiettivo strutturato»;
  - in «Funzioni future», gruppo AI clinica, entra la parte di Fase 2 della #141: proposta di stadio e grado, sempre confermata dal medico.
- **Academy:** lezione nuova «La cartella parodontale» nel modulo Clinica; ritocchi a «Percorso dell'igienista» e «Percorso del medico». Il testo clinico lo rivede il medico. Le schermate vanno nel pool del manuale, dopo il collaudo.
- **CKM:** messaggio per la sessione CKM con le lezioni cambiate e il commit di `staging`.
- **Registro `proposte-modifiche.md`:** #141 Fase 1 «Fatta (collaudo)»; #145 con il disegno comune; voci nuove per i seguiti.
- **Database:** le tabelle nascono all'avvio, nessuna patch da applicare a mano. `install.sql` si rigenera con la procedura solita, dopo l'avvio in sviluppo.
- **DPIA:** voce nuova nel registro delle dichiarazioni, nel repository della documentazione. Dati nuovi: misure parodontali, classificazione, fumo, diabete e HbA1c. Nessun invio a terzi né all'AI nella prima versione.
- **Documentazione:** il progetto va anche in `03-Product-Roadmap/Progetti`.
- **Direttive del medico** in `directives/ricerche/`, con le domande per la dentista consulente; il committente inoltra l'email del file delle domande per la dentista consulente.
- **Push su `staging` solo col via libera del committente.** Mai su `master`.

**Prima della produzione,** oltre al vincolo sui disegni:
- parere legale su firma della conferma, conservazione e accesso del paziente, più i tre quesiti del medico:
  - L1, quanto vale la conferma del titolare che dichiara albo e numero senza verifica;
  - L2, se l'igienista può registrare perdita ossea radiografica e causa della perdita dei denti;
  - L3, se vale la conferma di un dentista che non ha visitato il paziente;
- la #126, per il ruolo clinico del titolare;
- risposte della dentista consulente alle domande aperte;
- parere regolatorio, solo per la Fase 2.

## Punti da controllare in revisione

1. **Gruppi slittati.** Nessun percorso scrive un gruppo sul dente sbagliato: denti assenti, impianti nella recessione, esame parziale, «\*», gruppo rifiutato a metà.
2. **Vuoto non è zero.** In ogni indice, nel PDF e nell'esportazione.
3. **Due persone sulla stessa bozza.** Il secondo salvataggio riceve 409 e non sovrascrive.
4. **Esame confermato immutabile** anche con SQL diretto, e il reset demo funziona lo stesso.
5. **Conferma rifiutata dal server** a igienista e titolare con l'interruttore spento, con l'accesso negato nel registro.
6. **Confine per medico** nell'elenco «Da confermare» e nei segni «P».
7. **Niente valori clinici** nel registro degli accessi né nella memoria del browser.
8. **PDF:** caratteri fuori da Latin-1, pagine oltre la prima, filigrana.

## Seguiti fuori da questo piano

- **Esportazione del tenant:** oggi non comprende `tooth_conditions` né `odontogram_teeth`. L'odontogramma manca dall'archivio.
- **`package-lock.json`** è fermo alla versione 0.1.2.
- **`academy_catalog_build.py`** ha `IMAGE_VERSION = "0.4.6"`, mentre `catalog.json` porta `0.6.2`.
- **Bozze dimenticate:** un elenco delle bozze aperte di tutti i pazienti, come le note da firmare.
- **Evento di stampa** nel registro degli accessi: il tipo esiste ed è riservato; il PDF oggi risulta come lettura.
- **Cifratura per campo** delle note cliniche (#7, Slice 2b): quando arriva comprende anche i testi liberi della cartella parodontale.
