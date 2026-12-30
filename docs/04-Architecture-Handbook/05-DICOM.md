# 05 — DICOM (Imaging)

## Stato attuale: file conservati e immagini in sola consultazione

Dalla 0.19.0 (#228 A, ✅ in collaudo) Oravelys **conserva** i file DICOM e ne legge i dati di testa.
Dalla 0.23.0 (#228 F, ✅ in collaudo) ne **mostra anche le immagini**, in sola consultazione. Il visore non è certificato
come dispositivo medico: prima dei dati reali il parere MDR decide se resta acceso.

## 1. Cosa c'è oggi

- L'analisi radiologica AI (vedi [04-AI](04-AI.md)) opera su **immagini in
  formato standard** (JPG/PNG) caricate come documenti paziente su MinIO.
- I risultati (numerazione FDI, patologie) vengono riconciliati con
  l'odontogramma del paziente.
- **Scheda dell'esame** (0.19.0): i dati letti dal file accanto a quelli del paziente, con un avviso
  se non corrispondono. «Visto» resta un gesto del dentista, mai automatico.
- **CBCT in ZIP** (0.20.0): scheda con nome, data di nascita, data dell'esame e numero di file, letti da
  tutti i file; avviso se lo ZIP contiene dati di più persone.
- **Immagini** (0.23.0): endorali, ortopanoramiche, teleradiografie, CBCT e risonanze a tutto schermo, per medici e
  igienisti, anche da uno ZIP senza scaricarlo. Si ingrandisce, si sposta, si regolano luminosità e contrasto, si
  scorrono gli strati. Destra e sinistra compaiono solo se il file le indica; strati mancanti o in ordine non
  verificabile sono dichiarati.
- **Avvisi:** scritta fissa «Visore non certificato come dispositivo medico»; segnalazione se paziente, data o tipo di
  esame non corrispondono (#230). Uno ZIP con dati di più persone si guarda solo dopo la conferma dei dati.
- **Interruttore** di ambiente (`DICOM_VIEWER_ENABLED`), applicato dal server: spento, resta la scheda e niente si cancella.
- **Decompressione separata:** gira in un processo del browser a parte, con una regola sui contenuti sua; quella
  dell'applicazione non cambia.
- Nessuna integrazione PACS.

## 2. Cosa manca (per il supporto DICOM)

- Ricezione dagli apparecchi dello studio (#228 D).
- Misure e piani ricostruiti (MPR) per le CBCT: esclusi per scelta dal visore attuale.
- Eventuale interoperabilità PACS / DICOMweb (WADO/QIDO/STOW).
- Conversione DICOM → immagine per il pipeline AI esistente.

## 3. Note di progettazione (quando verrà affrontato)

- I file grandi si caricano a blocchi e sono cifrati per account (0.20.0, #78).
- I metadati paziente presenti nei tag DICOM sono dati personali: rientrano
  nella strategia di cifratura/minimizzazione GDPR (vedi [07-Security](07-Security.md)).
- L'inferenza AI resterebbe nel servizio Python, aggiungendo uno step di
  decodifica DICOM a monte.

> Riferimento roadmap: **#228**, rilascio D (apparecchi); analisi AI dei
> DICOM nell'elemento **#8**.
