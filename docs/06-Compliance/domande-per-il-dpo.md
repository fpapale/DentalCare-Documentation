# Domande per il DPO, per fase e per processo

**Aggiornato al:** 30/12/2026
**Per chi:** il DPO e il committente.
**A cosa serve:** riunisce in un posto solo le domande aperte che erano sparse nei documenti di compliance, divise in fase amministrativa e fase clinica e, dentro ogni fase, per processo dello studio. Ogni gruppo comincia con il contesto; ogni domanda rimanda alla voce che la spiega in dettaglio.

- Le scelte di progetto e i rischi restano nel [registro delle dichiarazioni DPIA](dichiarazioni-dpia.md) (voci D-xx).
- I flussi verso i fornitori AI sono nell'[inventario](inventario-flussi-ai-per-dpo.md).
- Quando una risposta arriva si scrive qui, con la data, e si aggiorna la voce collegata. Una domanda non si cancella.

Oggi nessun ambiente contiene dati di pazienti reali (D-60). **«Prima dei dati reali»** vuol dire che la risposta serve per la DPIA, che è una condizione del go-live.

Il numero dice la fase: **A** amministrativa, **C** clinica.

**Fase amministrativa**

| Processo | Domande aperte | Quando servono |
|---|---|---|
| [A1. Rapporto con lo studio e fornitori](#a1-rapporto-con-lo-studio-e-fornitori) | 4 | prima dei dati reali |
| [A2. Telefonate e prenotazioni con Giulia](#a2-telefonate-e-prenotazioni-con-giulia) | 3 | prima dei dati reali |
| [A3. Agenda, avvisi e richiami](#a3-agenda-avvisi-e-richiami) | 2 | prima dei dati reali |
| [A4. Copilot amministrativo](#a4-copilot-amministrativo) | 4 | prima dei dati reali |
| [A5. Registro degli accessi e personale](#a5-registro-degli-accessi-e-personale) | 3 | prima dei dati reali |
| [A6. Piano Freelance](#a6-piano-freelance) | 10, in un documento a parte | prima del rilascio del piano |

**Fase clinica**

| Processo | Domande aperte | Quando servono |
|---|---|---|
| [C1. Cartella clinica e accesso d'urgenza](#c1-cartella-clinica-e-accesso-durgenza) | 5 | prima dei dati reali |
| [C2. Copilot clinico](#c2-copilot-clinico) | 2 | prima di accenderlo in produzione |
| [C3. Analisi AI delle radiografie](#c3-analisi-ai-delle-radiografie) | 1 | prima di accenderla con dati reali |
| [C4. Academy e base di conoscenza clinica](#c4-academy-e-base-di-conoscenza-clinica) | 3 | prima delle chiavi definitive dei fornitori |
| [C5. CLIPS, analisi predittiva](#c5-clips-analisi-predittiva) | 3 | prima dello sviluppo con dati reali |

---

## Fase amministrativa

Tutto ciò che riguarda contratti, contatti con il paziente, agenda, organizzazione e personale.

### A1. Rapporto con lo studio e fornitori

**Contesto.** Lo studio usa Oravelys come servizio in abbonamento. I dati dei pazienti sono dello studio; DentalCare li tratta per suo conto e si serve di fornitori: OpenAI (Copilot), Retell AI e OpenAI (telefonate), Brevo (e-mail, comprese le fatture ai pazienti). Nell'inventario del 18/09 nessun accordo con OpenAI e Retell risulta firmato.

| # | Domanda | Voce |
|---|---|---|
| A1.1 | È corretta l'impostazione «studio titolare, DentalCare responsabile», con i fornitori come sub-responsabili? | Inventario §1-bis |
| A1.2 | Quale base giuridica va indicata per ogni riga della tabella del ROPA? | Inventario §1-bis |
| A1.3 | OpenAI e Retell: gli accordi devono escludere l'addestramento sui dati, e con quali limiti di conservazione presso il fornitore? | Inventario §2.2, §2.4, §3; D-14 |
| A1.4 | OpenAI e Retell: dove sono trattati i dati, e servono clausole tipo e valutazione del trasferimento fuori dall'UE? | Inventario §2.3 |

### A2. Telefonate e prenotazioni con Giulia

**Contesto.** Il paziente telefona a un numero unico. Giulia, un'assistente AI che si presenta come tale, riconosce lo studio, cerca il paziente e prenota, sposta o disdice. La voce passa da Retell; il testo va a OpenAI senza pseudonimizzazione, a differenza del Copilot. Chi chiama può raccontare sintomi.

| # | Domanda | Voce |
|---|---|---|
| A2.1 | Che cosa deve dire l'informativa all'inizio della chiamata, e qual è il perimetro dei dati da dichiarare? | Inventario §2.1, flusso C |
| A2.2 | Per quanto tempo si possono conservare audio e trascrizione presso il fornitore? | Inventario §1-bis, righe C1 e C2 |
| A2.3 | Gli accordi con OpenAI e Retell bastano, o le telefonate devono passare dal gateway che pseudonimizza prima dei dati reali? | D-20 (sezione 2 del registro) |

### A3. Agenda, avvisi e richiami

**Contesto.** Quando si libera un posto, SkedulAI, un servizio interno, propone quali pazienti contattare; una persona telefona e conferma. Dopo ogni operazione sull'agenda il programma propone un avviso al paziente, per e-mail o WhatsApp, che una persona decide se inviare.

| # | Domanda | Voce |
|---|---|---|
| A3.1 | Su quale base giuridica lo studio contatta un paziente per proporgli un orario diverso? | D-130 |
| A3.2 | Per quanto tempo si conservano gli avvisi già chiusi? | D-28 |

### A4. Copilot amministrativo

**Contesto.** Segreteria e clinici chiedono all'assistente di agenda, pazienti e preventivi. L'assistente legge i dati del programma e risponde usando un modello di OpenAI. Un gateway sostituisce nomi e contatti con codici prima dell'invio: i dati restano personali. Non partono anamnesi, denti e note, ma il nome della prestazione sì.

| # | Domanda | Voce |
|---|---|---|
| A4.1 | Il nome della prestazione, legato a un paziente pseudonimizzato, è un dato sulla salute: quale condizione dell'art. 9 ne copre l'invio al fornitore? | D-02 |
| A4.2 | La pseudonimizzazione del gateway è una minimizzazione sufficiente, sapendo che un nome raro o una data nel testo libero possono sfuggire? | Inventario §2.7; D-01, D-04, D-15 |
| A4.3 | Per quanto tempo si conserva il registro delle azioni del Copilot, che oggi non ha scadenza e può contenere nomi? | D-31; inventario §1-bis, riga A5 |
| A4.4 | Per quanto tempo si conservano i metadati delle chiamate nel gateway? | D-08 |

### A5. Registro degli accessi e personale

**Contesto.** Il programma registra chi consulta e modifica i dati clinici, compresi i tentativi negati. Il titolare riceve avvisi sui comportamenti insoliti, per esempio molti pazienti aperti in pochi minuti. Sono anche dati sul lavoro del personale.

| # | Domanda | Voce |
|---|---|---|
| A5.1 | La conservazione minima di 24 mesi, senza cancellazione automatica, è adeguata? | D-100 |
| A5.2 | Alla chiusura dell'account il registro completo va allo studio con l'export: è corretto? | D-100 |
| A5.3 | Gli avvisi al titolare rientrano nei controlli a distanza (art. 4 dello Statuto dei lavoratori)? Che cosa va scritto nell'informativa al personale? *Anche per il consulente del lavoro.* | D-101 |

### A6. Piano Freelance

**Contesto.** Un professionista senza studio proprio lavora in studi di terzi e tiene nel suo spazio i dati dei pazienti che cura lì. Va chiarito chi è titolare di quei dati. Il piano non si rilascia senza la risposta.

Le dieci domande (Q1–Q10) sono nella [proposta per il DPO](proposta-dpo-126-titolarita-freelance.md#6-domande-per-il-dpo), con le situazioni reali e il modello proposto. Voce D-90.

---

## Fase clinica

Tutto ciò che riguarda la cura: cartella, immagini e strumenti di supporto al medico.

### C1. Cartella clinica e accesso d'urgenza

**Contesto.** La cartella la aprono solo i clinici. Dove ognuno vede i soli pazienti che segue, un dentista che deve curare subito il paziente di un collega assente può aprirla per un tempo limitato, dichiarando il motivo. L'accesso finisce nel registro e genera un avviso al titolare e al medico di riferimento.

| # | Domanda | Voce |
|---|---|---|
| C1.1 | Chi deve rileggere gli accessi d'urgenza, e ogni quanto? | D-132 |
| C1.2 | Per quanto tempo si conservano gli accessi d'urgenza? Oggi non c'è una cancellazione automatica. | D-134 |
| C1.3 | Un titolare che non è un clinico può leggere il motivo dell'accesso, che è un dato sulla salute, anche se non può aprire la cartella? | D-134, D-91 |
| C1.4 | L'accesso alla cartella secondo la qualifica professionale, già in collaudo, si può dichiarare così com'è? | D-91 |
| C1.5 | Come va spiegato ai pazienti che una nota firmata si corregge con un'aggiunta o un annullamento motivato, e non riscrivendola? | D-110 |

### C2. Copilot clinico

**Contesto.** È lo stesso assistente, usato dal medico per consultare anamnesi, odontogramma, diagnosi e piani di cura. È acceso solo in sviluppo e collaudo, con dati fittizi, e spento in produzione. Per accenderlo vanno aggiornati DPIA e accordo con il fornitore.

| # | Domanda | Voce |
|---|---|---|
| C2.1 | Quale condizione dell'art. 9 copre l'invio al fornitore di anamnesi, odontogramma e diagnosi pseudonimizzati? | Inventario §1-bis, righe A3 e A4; D-09 |
| C2.2 | Per l'uso clinico basta la pseudonimizzazione del gateway, o servono altre misure prima di accenderlo? | Inventario §2.7; D-01, D-09 |

### C3. Analisi AI delle radiografie

**Contesto.** Un servizio interno cerca possibili carie sulle ortopanoramiche e le propone al medico, che conferma o rifiuta. Nessuna immagine esce dall'infrastruttura. La qualifica di dispositivo medico è una questione a parte, per l'esperto MDR.

| # | Domanda | Voce |
|---|---|---|
| C3.1 | Quale base giuridica e quale condizione dell'art. 9 valgono per l'immagine e per l'esito? | Inventario §1-bis, righe D1 e D2 |

### C4. Academy e base di conoscenza clinica

**Contesto.** DentalCare Clinical Knowledge risponde alle domande sul programma (chat dell'Academy) e sulle linee guida cliniche. Domande e brani vanno a fornitori esterni. Le stesse domande valgono per entrambi gli usi. Non sono previsti dati di pazienti, ma chi scrive potrebbe inserirli per errore: oggi c'è un'istruzione, non un filtro.

| # | Domanda | Voce |
|---|---|---|
| C4.1 | Quali condizioni su addestramento e conservazione servono con i fornitori delle risposte e della ricerca (Anthropic, OpenAI, Cohere o Voyage AI)? | D-114, D-117 |
| C4.2 | È accettabile un trattamento fuori dall'UE delle domande, o serve un'area europea? | D-115 |
| C4.3 | Basta l'istruzione di non scrivere dati di pazienti, o serve un filtro tecnico? | D-116, D-120 |

### C5. CLIPS, analisi predittiva

**Contesto.** È un progetto futuro: stimare complicanze e proporre richiami a partire dalla storia clinica. Nessuna funzione è in esercizio e nessun dato reale è usato. Dettaglio nell'[addendum](Fase-4-Clinical-Intelligence-DPIA-Addendum.md).

| # | Domanda | Voce |
|---|---|---|
| C5.1 | L'analisi predittiva è una nuova finalità? Con quale base giuridica? | D-105 |
| C5.2 | A quali condizioni si possono usare dati storici per addestrare modelli, e serve una DPIA dedicata? | D-106 |
| C5.3 | Come si classificano i codici clinici, ricavati dalla cartella, che CLIPS manderebbe alla base di conoscenza e ai suoi fornitori? | [Handbook 17](../04-Architecture-Handbook/17-Clinical-Event-Model-and-Predictive-AI.md), lavoro A8 |

---

## Voci del registro ancora da scrivere

Funzioni già in collaudo che non hanno ancora una voce: le domande relative si aggiungeranno con la voce.

| Processo | Che cosa manca |
|---|---|
| Fase clinica, cartella | Foto e note scritte in Oravelys, importazione da parte dell'assistente, dati contenuti nei file DICOM (#228) |
| Fase clinica, cartella | Fumo e diabete letti dall'anamnesi nella cartella parodontale (#197) |
| Da definire | #216, dopo il passaggio in produzione |
