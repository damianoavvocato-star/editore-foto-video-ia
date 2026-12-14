# Mappa generale del progetto — MagicIAedit

> Documento di riferimento operativo delle decisioni dell'utente e delle attività concordate. Da consultare prima di ogni nuovo blocco di sviluppo e aggiornare quando l'utente approva nuove funzioni o cambia una decisione.
>
> Repository: `damianoavvocato-star/editore-foto-video-ia`  
> Branch di lavoro: `feature/magiciaedit-cloud-foundation`  
> `main` resta intatto. APK soltanto nella fase 6, come ultimo passaggio.

## 1. Mappa visiva

```mermaid
flowchart TD
    A["MagicIAedit — Editore Foto e Video IA"] --> B["Prodotto e piattaforme"]
    A --> C["Esperienza creativa"]
    A --> D["Account e pannelli"]
    A --> E["Business e monetizzazione"]
    A --> F["Sicurezza e infrastruttura"]
    A --> G["Distribuzione e crescita"]
    A --> H["Piano di consegna"]

    B --> B1["Android · iPhone · Desktop"]
    B --> B2["Italiano · Inglese · Francese · Arabo · Spagnolo + lingue principali"]
    B --> B3["Free per funzioni base · Premium per funzioni avanzate"]

    C --> C1["Editor manuale foto/video"]
    C --> C2["MagicIAedit: montaggio automatico"]
    C --> C3["Studio IA: crea anche da prompt senza media"]
    C --> C4["Voce · sottotitoli · traduzione · doppiaggio"]
    C --> C5["Foto e video avanzati · export · condivisione"]

    D --> D1["Proprietario: controllo completo"]
    D --> D2["Amministratore: console separata e limitata"]
    D --> D3["Assistenza: ticket e accesso consensuale"]
    D --> D4["Collaboratore: TeamStudio e permessi"]
    D --> D5["Utente: account, progetti, Premium"]

    E --> E1["Premium · pagamenti · rinnovi"]
    E --> E2["Referral bilaterale: 1 mese a entrambi"]
    E --> E3["Crediti · quote · costi IA"]
    E --> E4["Famiglia Premium"]

    F --> F1["Autorizzazioni e isolamento account"]
    F --> F2["2FA · sessioni · reset password"]
    F --> F3["Audit verificabile · backup · privacy"]
    F --> F4["Job durevoli · retry · storage privato"]

    G --> G1["Social e pubblicazione"]
    G --> G2["AdCreator · brand kit · analytics con consenso"]
    G --> G3["Team · e-commerce · LMS/SCORM"]

    H --> H1["Fasi 1–5: implementazione, test, hardening"]
    H --> H2["Gate finale: verifica completa"]
    H --> H3["Fase 6: APK finale, ultima attività"]
```

## 2. Identità e decisioni che non vanno cambiate senza autorizzazione

- Nome del prodotto: **MagicIAedit — Editore Foto e Video IA**.
- La funzione di auto-montaggio si chiama **MagicIAedit**, non MagicCut.
- Prodotto multipiattaforma: Android, iPhone e computer.
- Esperienza multilingue: almeno italiano, inglese, francese, arabo e spagnolo, con estensione alle principali lingue usate nelle app.
- Modello commerciale deciso: funzioni di base gratuite; abbonamento Premium per strumenti e capacità più complesse.
- Referral deciso: un mese gratuito per chi invita e un mese gratuito per la persona invitata, dopo controlli antifrode e maturazione del referral.
- Tutti i video creati devono poter essere salvati e condivisi con social network o altre persone.
- L'utente deve poter ingrandire il video anche durante la riproduzione del risultato generato/esportato.
- Prevedere formati di esportazione comuni, inclusi MP4 e AVI, oltre agli altri formati supportati realmente dai codec.
- Non rinominare il prodotto, non sostituire MagicIAedit con MagicCut e non cambiare l'identità grafica approvata senza chiedere.
- La scorciatoia per le **ultime 2 foto** deve essere disponibile, ma non deve mai limitare l'accesso alla galleria completa.
- L'utente vuole che l'assistente proceda in blocchi ampi e autonomi dopo “Procedi/Prosegui”, evitando conferme ripetitive.
- L'utente usa soprattutto Android: preferire modifiche dirette al repository e ridurre al minimo le istruzioni manuali da Termux.
- Comunicare sempre con trasparenza limiti, test mancanti e dipendenze esterne. Mai dichiarare completata una funzione solo perché esiste una schermata o un endpoint.

## 3. Mappa delle funzioni del prodotto

### 3.1 Editor foto e video manuale
- Importazione di foto e video, selezione multipla, libreria media, progetti salvati e riaperti; la libreria ordina i progetti per ultima modifica (più recente in cima), con ordinamento stabile per nome in caso di parità. La home mostra i quattro più recenti nello stesso ordine, senza invertire la lista.
- Timeline multi-traccia, taglio, trim, split, riordino, transizioni, testo, titoli, sticker, filtri, effetti, audio, voiceover, musica e sottotitoli.
- Controlli avanzati da completare: keyframe, curve di velocità, maschere, tracking, chroma key, stabilizzazione, color grading, LUT/HDR, multicamera, proxy e anteprima fluida.
- Player con zoom durante playback; mantenere zoom anche sul video già esportato.
- Gestione font e fallback, inclusa corretta resa RTL per arabo.
- Esportazione con preset e formati realmente verificati (MP4, AVI, MOV, WebM e altri compatibili).
- Undo/redo, autosave, versioni, recupero progetti, gestione errori e risorse mancanti.
- Nessun pulsante deve restare un placeholder che dichiara una funzione disponibile.

### 3.2 MagicIAedit — auto-montaggio intelligente
- Deve poter analizzare le foto e i video selezionati, scegliere automaticamente i contenuti più adatti e creare una proposta di montaggio.
- Deve proporre ritmo, ordine, tagli, transizioni, musica, testi e stile, in base al contesto e all'obiettivo.
- L'utente deve sempre poter rivedere il risultato e poi salvarlo, modificarlo o pubblicarlo.
- La funzione deve essere richiamabile nelle schermate e nei contesti pertinenti dell'app, non confinata a una sola pagina.
- Quando si selezionano o cambiano foto/video, deve poter aggiornare la proposta IA in modo contestuale, senza sovrascrivere modifiche manuali non confermate.
- Servono provider reali, gestione credenziali lato server, costi, quote, errori, retry, cancellazione e consenso.
- Distinguere sempre tra analisi/piano locale e generazione cloud effettivamente eseguita.

### 3.3 Creazione da prompt senza foto o video
- L'utente può chiedere un contenuto completo anche senza caricare media.
- Esempio approvato come caso d'uso: “crea una miniserie romantica di 10 puntate, minimo un minuto per puntata”.
- Il sistema deve creare concept, personaggi, episodi, script, scene, storyboard, dialoghi, voci, media e montaggio, con continuità narrativa.
- L'utente deve poter modificare ogni episodio/scena e approvare prima della generazione o pubblicazione.
- Non confondere una scaletta/template con la generazione completa dei 10 episodi.
- Prevedere AI Director/MagicIA Brain, memoria creativa del progetto, varianti, revisione scene e continuità dei personaggi.

### 3.4 Universal Creative Studio
- Tipi di progetto richiesti: script-to-video, document-to-video, slides-to-video, avatar video, talking photo, translate/dub, interactive video, bulk personalization, screen explainer.
- Nel campo delle lingue di destinazione, normalizzare codici BCP-47, rimuovere duplicati mantenendo l'ordine e rifiutare i token non validi; limite massimo 20.
- Bozze, anteprima, revisione, consenso, invio esplicito alla coda, stato, retry, annullamento e storico.
- Nessun provider deve essere dichiarato operativo senza configurazione e chiamata di prova.
- La coda e le bozze già implementate costituiscono una base, non prova che i video siano già generati realmente.

### 3.6 MagicLink IA — link universali e serie da tradurre
- L'utente può incollare o condividere un URL da siti e piattaforme supportati e descrivere in linguaggio naturale il risultato desiderato.
- Il sistema riconosce piattaforma e tipo di contenuto quando le informazioni sono accessibili; deve mostrare con chiarezza cosa è stato effettivamente letto e cosa non è accessibile.
- Per le serie: individuazione degli episodi accessibili, elenco ordinato, selezione di una o più puntate e lavorazione batch con stato, retry e annullamento.
- Azioni previste: trascrizione, traduzione dei sottotitoli, doppiaggio, riassunto e apertura del materiale in MagicIAedit per il montaggio.
- Il contenuto remoto può essere elaborato solo tramite accessi, API o importazioni autorizzate e nel rispetto dei termini della piattaforma, dei diritti e del consenso. Se un link non è leggibile, proporre l'importazione di un file che l'utente è autorizzato a utilizzare.
- Mai aggirare login, DRM, paywall, protezioni tecniche o limitazioni di accesso. Nessuna promessa di compatibilità universale: dichiarare i limiti per ogni piattaforma.
- UI Flutter disponibile nella navigazione: incolla da appunti, istruzione in linguaggio naturale e presentazione dello stato di riconoscimento. Backend in modalità metadata-only: non scarica né analizza ancora i media. Connettori di estrazione autorizzata, elenco episodi e provider ASR/traduzione/TTS restano da implementare.


### Normalizzazione codici lingua Studio
- I codici BCP-47 accettati comprendono lingua, sottotag script opzionale e regione alfabetica o numerica opzionale (es. `zh-Hant-TW`, `sr-Latn-RS`, `es-419`).
- Flutter normalizza maiuscole/minuscole e rimuove duplicati mantenendo l'ordine; backend e modello Flutter applicano lo stesso profilo supportato. I token non validi vengono rifiutati.

### 3.5 Audio, voce, lingue e sottotitoli
- ASR/trascrizione con timestamp e, quando disponibile, diarizzazione speaker.
- Traduzione segmentata, glossario e controllo qualità.
- TTS, voci, voiceover, doppiaggio, sincronizzazione labiale e talking photo, nel rispetto dei consensi e dei diritti.
- Sottotitoli SRT/VTT/ASS importabili ed esportabili e collegati alla timeline.
- OCR per testi visibili nei video e sostituzione testi dove tecnicamente possibile.
- Batch di localizzazione per molte lingue, anche 20+, con output separati, ZIP, retry e verifica.
- Interfaccia localizzata in tutte le lingue previste, non soltanto alcune stringhe; arabo con layout RTL corretto.

### 3.6 Strumenti foto e video IA avanzati
- Foto: restauro, colorizzazione, rimozione oggetti, rimozione/sostituzione sfondo, ritocco, prospettiva, movimento 3D e ricerca foto simili.
- Video: denoise, enhancement, upscaling, interpolazione frame, stabilizzazione, rilevamento scene, trascrizione modificabile e creazione clip brevi.
- Copertine, titoli, descrizioni e metadati suggeriti automaticamente ma sempre revisionabili.

## 4. Mappa dei ruoli e dei pannelli

### Proprietario
- Console autonoma con dashboard e statistiche reali.
- Gestione account, ruoli, permessi, sospensione/riattivazione e reset password.
- Gestione Premium: concessioni, estensioni, revoche, famiglia, quote e crediti.
- Configurazione provider IA, feature flags, limiti, costi e stato servizi.
- Audit consultabile, filtrabile, esportabile e con protezione antimanomissione.
- Gestione segnalazioni, ticket, diagnostica, code, backup, ripristino e stato infrastruttura.
- Può avere controllo completo; proteggere comunque gli account e le sessioni.

### Amministratore
- Console distinta da quella Proprietario, con permessi operativi limitati.
- Gestione utenti e collaboratori solo nei limiti autorizzati.
- Consultazione abbonamenti, ticket, segnalazioni e diagnostica secondo policy.
- Non può creare o promuovere un Proprietario, modificare il Proprietario, elevarsi i privilegi o accedere a progetti/file privati senza consenso.
- Tutte le azioni sensibili devono essere autorizzate dal backend e registrate.

### Assistenza
- Console ticket con assegnazione, risposta, priorità, stato, escalation e cronologia.
- Accesso assistito a progetti/file solo con consenso esplicito, limitato nel tempo e auditato.
- Nessuna lettura indiscriminata di contenuti privati.

### Collaboratore
- TeamStudio con inviti, incarichi, progetti condivisi, commenti, revisioni, approvazioni, versioni e revoca.
- Permessi granulari per progetto e ruolo.
- Nessun accesso implicito a contenuti non condivisi.

### Utente
- Account, sicurezza, progetti, libreria media, esportazioni, condivisione, Premium, referral e famiglia.
- Controllo dei consensi, privacy, dati, sessioni e cancellazione.

## 5. Account, Premium e modello economico
- Collegare realmente le schermate Premium alla navigazione; le voci “Premium” e “Invita” non devono aprire genericamente l'editor.
- Integrare acquisti e abbonamenti per store mobile e web: validazione ricevute, webhook, rinnovi, cancellazioni, rimborsi, cronologia e sincronizzazione entitlement.
- Definire matrice Free/Premium per ogni funzione, limiti e quote, visibili e applicati dal backend.
- Referral bilaterale: mese gratuito a entrambe le persone, attribuzione affidabile, antifrode, regole di maturazione, storico e revoca in caso di abuso.
- Premium famiglia: inviti, posti, limiti, uscita e revoca.
- Crediti IA e costi: ledger idempotente, saldo, limiti per utente e controlli anti doppio addebito.
- Grant Premium manuali da console Proprietario, con motivazione, scadenza e audit.

## 6. Sicurezza, privacy e affidabilità
- Autorizzazione lato backend per ogni operazione; UI non è una barriera di sicurezza.
- Isolamento account per progetti, media, asset, download, export, queue e storage cloud.
- 2FA per Proprietario e valutazione/enforcement per Admin e Assistenza; recovery sicuro.
- Password temporanee con scadenza (implementazione iniziale 24 ore già aggiunta; mantenere test e migrazioni).
- Sessioni revocabili, audit e protezione da escalation privilegi.
- Audit antimanomissione e verifiche di integrità.
- Storage privato, URL firmati a scadenza, cifratura, retention e cancellazione.
- Backup e restore verificati; cestino e versioning dove appropriato.
- Job durevoli: riavvio, lease, retry, resume, idempotenza e nessun doppio addebito.
- SafeMedia protetto da PIN/biometria dove disponibile.
- Rimozione metadati GPS su richiesta/secondo impostazioni; Privacy Director e controlli privacy.
- Diagnostica e telemetria minimizzata, trasparente e con consenso quando necessario.

## 7. Marketing, collaborazione e distribuzione
- AdCreator, materiali promozionali, brand kit e template.
- MultiSocial: collegamento canali, programmazione e pubblicazione con OAuth sicuro e consenso.
- Player incorporabile e link di condivisione con permessi/scadenza.
- Analytics rispettose della privacy e opt-out.
- Contenuti e-commerce, personalizzazione massiva e bulk video.
- LMS/SCORM per contenuti formativi.
- TeamStudio e flussi di approvazione.
- Build e test distinti per Android, iOS, Windows, macOS e Linux; non dichiarare un target pronto senza build/installazione verificata.

## 8. Sequenza ufficiale di lavoro concordata: 6 fasi

Questa è la numerazione canonica da seguire per la ripresa del progetto, come indicato nel file di continuità del backup del 12 novembre 2026. Le precedenti note con una diversa distribuzione delle aree sono riferimenti storici: non devono cambiare l'ordine qui definito.

1. **Fase 1 — Audit e stabilizzazione:** verificare backup, branch, commit, struttura, dipendenze, documentazione, CI e regressioni; stabilire una base affidabile senza perdere funzionalità.
2. **Fase 2 — Editor core, progetti e persistenza:** completare importazione media, libreria, timeline, editing non distruttivo, player, autosalvataggio, recupero e gestione dei progetti.
3. **Fase 3 — Backend, rendering, audio ed export:** completare API, job durevoli, FFmpeg, pipeline audio/video, cancellazione e retry, formati di esportazione e collegamento reale Flutter/backend.
4. **Fase 4 — IA MagicIAedit, lingue, condivisione, Premium e referral:** rendere operative MagicIAedit, MagicLink e Studio IA con provider reali; completare traduzione, voce/doppiaggio, localizzazione, condivisione, Premium, crediti, famiglia e referral.
5. **Fase 5 — Test, sicurezza, carico e compatibilità piattaforme:** campagne complete ai traguardi concordati, hardening, privacy, isolamento account, backup/restore, prestazioni, accessibilità e verifiche sui dispositivi/piattaforme supportati.
6. **Fase 6 — APK finale:** solo dopo il completamento e la verifica delle fasi 1–5. La creazione e la verifica dell'APK sono l'ultima attività; non anticipare build o artefatti APK.

Le fondamenta di account, ruoli e sicurezza possono essere predisposte nella Fase 1; le funzioni commerciali Premium/referral sono completate nella Fase 4 e il relativo hardening è verificato nella Fase 5.

## 9. Regole operative per ogni sessione di sviluppo
1. Prima leggere il codice e lo stato CI attuali; non presumere che il repository sia rimasto invariato.
2. Lavorare su `feature/magiciaedit-cloud-foundation`; non modificare `main` e non fare merge della PR senza autorizzazione esplicita.
3. Procedere in batch ampi: analisi, implementazione, test, correzione, verifica CI e aggiornamento documentazione.
4. Dopo “Procedi/Prosegui”, continuare il prossimo blocco senza chiedere conferma per modifiche non distruttive già autorizzate.
5. Se serve una credenziale, approvazione esterna, acquisto o accesso che l'assistente non possiede, fermarsi solo su quel passaggio e spiegare il minimo intervento richiesto. Non chiedere password, token o codici 2FA in chat.
6. Ogni funzione deve avere criteri di accettazione e test positivi, negativi, autorizzazione e isolamento.
7. Per Flutter: unit/widget test e `flutter analyze`; per backend: pytest, test API e sicurezza.
8. Aggiornare `docs/MASTER_FEATURE_REGISTER.md` con stato e prove; questo documento è la mappa delle decisioni e dei rami funzionali.
9. Distinguere sempre implementato, parziale, mancante e bloccato. Non contare schermate placeholder come funzioni finite.
10. Comunicare i risultati verificati con commit, run CI e link, senza inventare percentuali o test.
11. Non creare APK prima della fase 6. Il preflight Android può controllare Gradle senza produrre APK.
12. Se una nuova richiesta modifica una decisione, aggiornare prima questa mappa e poi il registro funzionale.

## 10. Stato di partenza documentato
- Il registro funzionale `docs/MASTER_FEATURE_REGISTER.md` contiene 57 voci di lavoro nel primo inventario.
- Password temporanee: implementata scadenza a 24 ore con test aggiunti.
- Ultima verifica CI osservata durante il lavoro: 300 test backend superati, 139 test Flutter superati e analisi statica superata; Android preflight era ancora in esecuzione in quel momento. Ricontrollare il run prima di dichiarare lo stato attuale.
- La base Studio IA supporta bozze e coda con invio esplicito, ma il provider di generazione non è ancora abilitato.
- I pannelli di ruolo avevano una prima etichettatura e controlli, ma non erano ancora console autonome complete.
- Nessun APK finale è stato generato in questa fase.

## 11. Collegamenti interni
- Registro verificabile delle singole funzioni: `docs/MASTER_FEATURE_REGISTER.md`.
- Audit approfondito: `docs/FEATURE_AUDIT_2026-11-08.md`.
- Verbale di audit e stabilizzazione della Fase 1 (26 novembre 2026): `docs/PHASE1_AUDIT_2026-11-26.md`.
- Roadmap e aree di sviluppo: `docs/DEVELOPMENT_PLAN_50_AREAS.md` e `docs/ROADMAP_FUTURE_FEATURES.md`.
- Sicurezza: `docs/SECURITY_OPERATIONS.md` e `docs/ACCOUNT_AUTH_FOUNDATION.md`.
- Studio IA: `docs/STUDIO_JOB_ORCHESTRATION.md`, `docs/SYNTHESIA_PROVIDER_INTEGRATION.md`.
- Branding e operazioni: `docs/MAGICIAEDIT_BRANDING.md`, `docs/MAGICIAEDIT_OPERATIONS.md`.


## 12. Regola concordata: sviluppo e test per soglie del 5%

Il lavoro segue il ciclo di verifica a milestone concordato con l'utente:
- Le prime soglie di campagna sono **10%, 15%, 20% e 25%**; successivamente le campagne complete proseguono ogni 5 punti percentuali (30%, 35%, 40% e così via fino al 100%).
- Tra una milestone e la successiva si procede con sviluppo, integrazione e documentazione senza ripetere continuamente le campagne complete.
- Le funzionalità non testate non vengono marcate `done`; il progresso si calcola sui criteri del registro e sulle evidenze, non su schermate o righe di codice.
- GitHub Actions non deve eseguire le campagne complete automaticamente a ogni commit/PR. L'avvio è manuale tramite `run_full_validation=true` nel workflow **Flutter checks**.
- I controlli Android di preflight non producono APK. Il workflow non deve contenere un job di build APK prima della Fase 6.
- La build APK sarà introdotta/abilitata esclusivamente quando la Fase 6 sarà formalmente aperta.

La percentuale generale **32,76%** resta un riferimento storico provvisorio, non una misurazione certificata. La prossima campagna completa pianificata è al **35,00%**; l'evidenza del precedente gate del 30% non viene dichiarata ricostruita in questo audit. Le verifiche diagnostiche svolte durante l'audit sono riportate nel relativo verbale e non promuovono automaticamente funzionalità a `done`.

### MagicLink — stato sviluppo aggiornato

La schermata Flutter consente ora di organizzare manualmente fino a 50 URL in ordine di episodio, eliminare singoli link e inviare un riconoscimento sequenziale all'API autenticata. Ogni risultato indica la piattaforma e mantiene chiaro che il contenuto remoto non è stato scaricato. È disponibile anche il percorso per importare media locali autorizzati direttamente nella timeline dell'editor. Restano da sviluppare scoperta automatica degli episodi, estrazione autorizzata, ASR, traduzione, doppiaggio, stato persistente della serie e test di integrazione. La nuova UI è da verificare alla soglia del 35%.


### MagicLink — controllo raccolta e batch

La raccolta manuale degli episodi ora supporta riordino, copia dell'elenco, avanzamento del riconoscimento, annullamento cooperativo tra richieste e nuovo tentativo limitato ai link non riconosciuti. L'annullamento non interrompe forzatamente una richiesta HTTP già partita: evita l'avvio delle successive. La raccolta resta in memoria della schermata e non sopravvive ancora alla chiusura dell'app. Il backend continua a classificare soltanto i metadati del link e non scarica contenuti. Persistenza, coda durevole, connettori autorizzati e pipeline ASR/traduzione/TTS sono ancora da sviluppare.

### Home — localizzazione della schermata iniziale

La schermata iniziale usa ora le stringhe della tabella Copy per intestazione dello studio, slogan, testo hero, descrizioni delle sei scorciatoie, tooltip Premium e conteggio degli elementi dei progetti. I testi sono definiti per italiano, inglese, francese, spagnolo e arabo; il layout mantiene le etichette di navigazione e le azioni già esistenti. Restano da verificare rendering, overflow e direzione RTL nella campagna completa alla soglia del 35%. La localizzazione della home non implica che tutte le altre schermate siano già completamente tradotte.

### Localizzazione — direzione RTL globale per l'arabo

La direzione del testo viene ora applicata al livello radice di MaterialApp in base alla lingua selezionata: arabo RTL per l'intera applicazione, italiano/inglese/francese/spagnolo LTR. In questo modo anche home, schermate di servizio, navigazione e componenti che non avevano una Directionality propria ricevono la direzione corretta. Sono stati dichiarati esplicitamente i delegate Material, Widgets e Cupertino per le localizzazioni Flutter. Aggiunto un test unitario per la mappatura lingua/direzione, non eseguito prima della soglia 35%. Il controllo visivo di allineamenti, icone direzionali e overflow RTL resta parte della campagna completa.


### Verifica scadenza Premium
- Il modello espone `isPremiumAt(instant)` per verifiche deterministiche dell'attivazione Premium; il getter `isPremium` usa l'ora corrente.
- Alla data/ora esatta di `validUntil`, il diritto Premium risulta scaduto (`isAfter`); gli account Free non risultano Premium anche se hanno una data futura.
- Il client valuta soltanto i dati ricevuti: la concessione e la revoca dei diritti rimangono responsabilità del backend.

### Recupero della coda di salvataggio
La coda serializza le scritture per progetto e deve rimanere utilizzabile anche dopo il fallimento di un'operazione precedente. È stato aggiunto un test che simula un primo salvataggio fallito e verifica che il secondo venga eseguito; esecuzione rinviata al traguardo di test del 35%.

### Robustezza dei dati entitlement
La risposta API dei diritti account viene validata prima di costruire `UserEntitlement`: ID non vuoti, livello e origine riconosciuti, timestamp di scadenza stringa e valido. I payload malformati generano `FormatException` invece di errori di cast o lookup enum non uniformi. I test di regressione sono stati aggiunti e saranno eseguiti alla soglia concordata del 35%.


### Editor core — validazione dei progetti ripristinati (2 dicembre 2026)

- La deserializzazione dei progetti ora rifiuta dimensioni non positive o oltre 16384 px e frequenze fuori dall'intervallo 1–120 fps.
- Le clip ripristinate devono avere ID e sorgente non vuoti, inizio/offset non negativi, durata positiva, fine entro il limite della timeline, velocità finita tra 0,25× e 4× e transizioni ammesse entro 10 secondi.
- I keyframe oltre la durata della clip, le strutture JSON con tipi errati e gli ID duplicati di tracce/clip vengono rifiutati con `FormatException`, consentendo a `ProjectStore` di tentare il recupero dal backup invece di aprire dati incoerenti.
- La compatibilità schema v1 è mantenuta: i campi opzionali mancanti continuano a usare i valori predefiniti esistenti.
- Aggiunti test di regressione per i casi non validi. **Non eseguiti**: il piano di lavoro rinvia la campagna completa al prossimo gate concordato; nessun test o analisi Flutter viene dichiarato superato.
- P1-08 resta `partial`: validazione del modello e persistenza locale non certificano ancora importazione completa, preview/player, gesture, autosalvataggio su dispositivo e prova reale Android.


### Chiarimento misurazione avanzamento — 2 dicembre 2026

Le percentuali **32,76%** e **65%** presenti nelle note storiche sono entrambe stime provvisorie riferite a momenti e criteri differenti; nessuna delle due è una misurazione attuale certificata. Non usarle per dichiarare il completamento o per promuovere voci del registro. Il prossimo gate di campagna resta pianificato al 35%, ma prima di presentare una percentuale corrente occorre ricostruire il conteggio dai criteri e dalle prove del registro maestro. Fino ad allora lo stato viene comunicato per attività e verifiche effettive.


### Editor core — archiviazione privata dei media importati (2 dicembre 2026)

- L'importazione ora copia i file selezionati dal file picker in una directory privata dell'app, separata per ID progetto, prima di creare le clip della timeline. Le clip puntano alla copia gestita dall'app e non alla posizione temporanea fornita dal selettore.
- Aggiunto `ProjectMediaStore`: verifica gli ID progetto, normalizza i nomi file, evita collisioni e gestisce la cancellazione ricorsiva della sola cartella media appartenente al progetto eliminato.
- La cancellazione dei media viene eseguita dopo la cancellazione riuscita del record progetto; i file degli altri progetti restano isolati.
- Aggiunti test di regressione per copia, nomi sanitizzati, ID non sicuri e cancellazione selettiva. **Non eseguiti**, nel rispetto del gate di test al 35%; nessuna analisi Flutter o build avviata.
- I progetti creati prima di questa modifica possono ancora contenere percorsi sorgente esterni e non vengono migrati automaticamente in questo blocco. P1-08 resta `partial` fino a test della migrazione/riapertura, preview di tutti i tipi media, autosalvataggio e verifica su dispositivo.


### Riapertura progetti legacy e anteprima dalla timeline (14 dicembre 2026)

- Aggiunta migrazione al primo caricamento dei percorsi media esterni dei vecchi progetti verso lo storage privato per progetto. La copia originale non viene modificata; i percorsi delle clip vengono aggiornati e salvati nel progetto. I percorsi già appartenenti alla cartella privata vengono mantenuti senza una seconda copia.
- Se il file legacy non esiste più, la clip resta nel progetto e viene saltata nella scelta dell'anteprima iniziale; se nessuna sorgente è disponibile, il progetto si apre comunque con un messaggio esplicito.
- La selezione di una clip nella timeline ora notifica la schermata editor e aggiorna l'anteprima per immagini, video e audio. Il nome tecnico del file conserva l'estensione reale anche quando il titolo visualizzato della clip è personalizzato.
- Aggiunti test per migrazione singola, conservazione del file originale, idempotenza e sorgente mancante. **Non eseguiti**: il gate di test concordato non è stato ancora raggiunto. Nessuna build APK.
- Restano da verificare con Flutter SDK: compilazione, test completi, decodifica di formati reali, selezione rapida ripetuta di clip, e migrazione di progetti su dispositivo. P1-08 resta `partial`.
