# 05 — DICOM (Imaging)

## Stato attuale: file conservati con la scheda dell'esame, nessun visore

Dalla 0.19.0 (#228 A, ✅ in collaudo) Oravelys **conserva** i file DICOM e ne legge i dati di testa.
**Non mostra l'immagine**: il visore è pianificato (#228 F) e aspetta il parere MDR.

## 1. Cosa c'è oggi

- L'analisi radiologica AI (vedi [04-AI](04-AI.md)) opera su **immagini in
  formato standard** (JPG/PNG) caricate come documenti paziente su MinIO.
- I risultati (numerazione FDI, patologie) vengono riconciliati con
  l'odontogramma del paziente.
- **Scheda dell'esame** (0.19.0): i dati letti dal file accanto a quelli del paziente, con un avviso
  se non corrispondono. L'immagine si guarda nel programma dell'apparecchio; poi il dentista
  preme «Segna come visto».
- **CBCT in ZIP** (0.20.0): scheda con nome, data di nascita, data dell'esame e numero di file, letti da
  tutti i file; avviso se lo ZIP contiene dati di più persone.
- Nessuna lettura dei pixel e nessuna integrazione PACS.

## 2. Cosa manca (per il supporto DICOM)

- Lettura dell'immagine (pixel data).
- Ricezione dagli apparecchi dello studio (#228 D).
- Viewer DICOM lato frontend (finestratura, misure, MPR per CBCT).
- Eventuale interoperabilità PACS / DICOMweb (WADO/QIDO/STOW).
- Conversione DICOM → immagine per il pipeline AI esistente.

## 3. Note di progettazione (quando verrà affrontato)

- I file grandi si caricano a blocchi e sono cifrati per account (0.20.0, #78).
- I metadati paziente presenti nei tag DICOM sono dati personali: rientrano
  nella strategia di cifratura/minimizzazione GDPR (vedi [07-Security](07-Security.md)).
- L'inferenza AI resterebbe nel servizio Python, aggiungendo uno step di
  decodifica DICOM a monte.

> Riferimento roadmap: **#228**, rilasci D (apparecchi) e F (visore, dopo il parere MDR); analisi AI dei
> DICOM nell'elemento **#8**.
