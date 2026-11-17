# Piano di ascolto

Stato: proposta per la vista; nessuna modifica alla musica o alla vista è stata realizzata in questa chat.

## Verifica del sistema esistente

- La sessione espone tappa, avanzamento, distanza, tempo attivo del viaggio, velocità di replay, beat e BPM. Con timeline allocata la distanza segue l'avanzamento della timeline e il tempo del viaggio è interpolato sulla distanza. La mappa mostra posizione e coordinate interpolate sul percorso.
- L'analisi divide il profilo in zone di pendenza e raggruppa zone consecutive della stessa famiglia in macrosezioni. La sezione musicale corrente ha nome, indice, tonica e scala; nelle sessioni derivate dal percorso può riferirsi a una macrosezione con estremi e indici delle zone. Il report del percorso mostra profilo, zone, macrosezioni e, se richiesta, timeline con beat e finestre.
- Per la finestra musicale il profilo locale descrive copertura, pendenza media e assoluta, variazione rispetto a un intervallo precedente, zone e persistenza nella zona. L'adattamento, se abilitato e con copertura sufficiente, ricava intensità, cambiamento e persistenza normalizzati. La direzione dal GPX può scegliere identità, motivo e armonia; dipende dalla configurazione e può essere sovrascritta.
- Il meteo storico opzionale usa vento e precipitazioni orarie ERA5 lungo il percorso. Per ogni canale sono conservati disponibilità e copertura. Se l'interpretazione è attiva, il vento contribuisce alla pressione dinamica e la variazione di precipitazione al cambiamento del materiale. Sono indicazioni per l'adattamento, non una descrizione diretta del suono risultante.
- Il fondo opzionale associa categorie `surface` di OpenStreetMap ai tratti; associazioni ambigue o senza tag possono essere indisponibili. I dati OSM non sono storici e il fondo non ha una mappatura musicale. La pendenza del profilo e il fondo sono dati distinti.
- Il terminale mostra già posizione sintetica, sezione, armonia, macrosezione, voci e controlli; nei dettagli mostra anche il tratto e la pendenza dell'ultimo piano inviato. Mostra lo stato del meteo, non i suoi valori. Lo stato di sessione distingue `planning.current` dai piani futuri e dall'ultima decisione del coordinatore: quest'ultima può essere anticipata rispetto all'ascolto. Il piano inviato non conferma l'audio effettivamente prodotto.

Riferimenti: `src/desnivel/cli/ensemble_runtime.py`, `session_view.py`, `trip_direction.py`, `src/desnivel/trip/local_context.py`, `context.py`, `weather.py`, `surface.py`, `src/desnivel/music/environment.py`, `src/desnivel/reports/trip.js` e `src/desnivel/viewer/view.js`.

## Proposta di vista nel terminale

Due livelli della stessa vista, selezionabili durante la sessione. I valori seguenti sono inventati; i dati della finestra sono aggregati sull'intervallo indicato.

Vista compatta, per orientarsi durante l'ascolto:

```text
DESNIVEL · in esecuzione                         beat 128.0 · 110 bpm
PERCORSO   tappa 02 · km 12.34 / 42.00 · 29%
GENERALE   continuità 2 salita · km 10.20–15.80
LOCALE     finestra beat 128–144 · km 12.30–12.60 · pendenza −2.1%
MUSICA     sezione discesa · re minore
CONTESTO   fondo asphalt (80%) · vento 12 km/h · pioggia non disponibile
DETTAGLI   [tasto da definire] espandi
```

Vista estesa, con blocchi indipendenti e la stessa intestazione:

```text
DESNIVEL · in esecuzione                         beat 128.0 · 110 bpm
PERCORSO   tappa 02 · km 12.34 / 42.00 · 29% · tempo attivo 01:12:03
GENERALE   continuità 2 salita · km 10.20–15.80
LOCALE     finestra beat 128–144 · km 12.30–12.60 · pendenza −2.1%
MUSICA     sezione discesa · re minore

FINESTRA IN ESECUZIONE
  beat 128–144 · km 12.30–12.60 · zona 7
  pendenza −2.1% · copertura profilo 100%

CONTESTO DELLA FINESTRA
  fondo       asphalt · copertura 80%
  meteo       vento 12 km/h · pioggia non disponibile

INDICAZIONI MUSICALI · adattamento attivo
  terreno     intensità 0.42 · cambiamento 0.15 · persistenza 0.80
  meteo       pressione vento 0.30 · variazione pioggia non disponibile

VOCI E CONTROLLI
  [riepilogo delle voci e dei controlli della sessione]
DETTAGLI   [tasto da definire] comprimi
```

Mantenere i comandi e gli avvisi della sessione accessibili in entrambi i livelli. Usare il piano corrente per finestra, dati locali e indicazioni musicali; indicare esplicitamente quando manca. Distinguere posizione corrente e intervallo aggregato, zone multiple, copertura parziale, dato assente e interpretazione disattivata. Se una sezione non deriva dal percorso, non inventare una macrosezione. Aggiornare la posizione periodicamente e il contesto al cambio di finestra o stato, senza accumulare righe. I valori e le etichette esatte dipendono dai dati realmente presenti nello snapshot; nessuna stima deve essere presentata come misura istantanea. Il tasto e l'integrazione con i dettagli già esistenti restano da definire.

## Individuare un momento ascoltato

Annotare identificativo della tappa e della sessione/configurazione, beat del trasporto, intervallo di beat della finestra e km visualizzato; aggiungere BPM e un riferimento temporale della registrazione se disponibile. Il beat consente di confrontare il piano corrente con Live; distanza, zona e macrosezione collegano il momento al report e alla mappa. Con timeline allocata usare la sua associazione beat–percorso, non una conversione lineare presunta. Per ripetere il confronto conservare anche impostazioni, contesti caricati e stato dei controlli. Lo snapshot corrente da solo non costituisce uno storico: per ritrovare un momento passato occorre annotarlo durante l'ascolto o disporre di una registrazione dei dati sincronizzata, qui proposta e non ancora verificata come funzionalità esistente.

## Tendenza e variazioni locali

La forma del percorso calcola continuità strutturali: unisce tratti contigui con la stessa tendenza e, se configurato, può incorporare inversioni locali secondo soglie, conservandole come variazioni. La vista dedicata alla forma le mostra e lo stato della sessione le espone. La direzione musicale usa invece le macrosezioni e le loro campate, non gli episodi strutturali come sezioni musicali. L’adattamento locale usa dati aggregati per finestra e alcune voci applicano transizioni ai parametri: questo non equivale a guidare la musica con la tendenza strutturale.

Decisione per la vista: mostrare sempre, anche in modalità compatta, sia la continuità strutturale generale sia il dettaglio della finestra locale, con etichette distinte. La pendenza è aggregata sulla finestra, non misurata esattamente nel punto corrente. La vista estesa aggiunge i dettagli. Verificare su una sessione reale la corrispondenza temporale e la leggibilità; nessun cambiamento musicale è stato deciso.

## Ascolti e decisioni

Nessun ascolto registrato. Orientamento da valutare: usare la continuità generale come riferimento musicale e lasciare alle variazioni locali interventi più leggeri, per evitare cambi frequenti nei brevi saliscendi. Restano da definire gli aspetti musicali da mantenere stabili e il trattamento delle variazioni; la proposta richiede un confronto d’ascolto e non è stata implementata.

## Questioni aperte

- Quali informazioni devono restare sempre visibili e quali nei dettagli?
- Serve un comando per marcare un momento e salvarne i riferimenti? Destinazione e formato sono da decidere.
- Verificare su una sessione reale disponibilità e leggibilità dei campi, copertura ambientale e corrispondenza fra beat, finestra e audio; valutare eventuale latenza di riproduzione.
