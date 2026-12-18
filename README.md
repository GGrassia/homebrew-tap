# Tap Homebrew di GGrassia

Tap Homebrew personale con casks per app macOS e formule per strumenti da riga di comando dei miei progetti. Non è un tap ufficiale Homebrew: i pacchetti sono mantenuti in questo repository e, quando è previsto, vengono compilati in locale sul Mac dell'utente.

## Pacchetti disponibili

| Nome | Tipo | Descrizione | Sorgente |
|---|---|---|---|
| `rawarch` | cask | App macOS Rawarch: archivia RAW e TIFF in archivi `.rawa` e li ripristina come DNG o TIFF | [GGrassia/rawarch](https://github.com/GGrassia/rawarch) |
| `quickstoragerm` | cask | App macOS QuickStorageRM: trasferisce file da e verso un reMarkable via USB | [GGrassia/QuickStorageRM](https://github.com/GGrassia/QuickStorageRM) |
| `licmt` | formula | Compressore lossless per dati Bayer delle fotocamere | [GGrassia/licmt](https://github.com/GGrassia/licmt) |
| `openzl` | formula | CLI `zli` di OpenZL (Meta), codec predefinito di rawarch | [facebook/openzl](https://github.com/facebook/openzl) |

I nuovi progetti verranno aggiunti a questa tabella e nella cartella `Casks/` o `Formula/`.

## Installazione con CaskHub (consigliata per gli utenti normali)

[CaskHub](https://caskhub.app/) è un'app macOS gratuita e open source che offre un'interfaccia grafica per Homebrew Cask, senza dover usare il terminale. Esegue il vero `brew`, quindi quello che installi da CaskHub resta gestibile anche da riga di comando, e viceversa.

Requisiti: macOS 15.6 o successivo e Homebrew (CaskHub può installarlo guidandoti se manca). CaskHub gestisce solo i **cask**, non le formule: `rawarch` e `quickstoragerm` si installano da lì, mentre `licmt`, `openzl` e `go` arrivano automaticamente come dipendenze o si installano da Terminale.

I cask di un tap di terze parti non compaiono in Discover, Top Charts o nelle categorie di CaskHub: dopo aver aggiunto `ggrassia/tap` li trovi nella sezione **Taps** (e nella ricerca).

### Installare un cask

1. Installa CaskHub da <https://caskhub.app/> oppure con:

   ```bash
   brew install --cask caskhub
   ```

2. Apri CaskHub e seleziona **Taps** nella barra laterale. Se la voce non è visibile, attivala in Impostazioni → **Show Taps**.
3. Clicca **+** (**Add Tap**) in alto, oppure **Add Tap** nella schermata vuota.
4. Nel campo incolla il comando completo del pacchetto che vuoi installare, per esempio:

   ```bash
   brew install --cask ggrassia/tap/rawarch
   ```

   Per QuickStorageRM il comando è `brew install --cask ggrassia/tap/quickstoragerm`.

   CaskHub riconosce il comando, aggiunge il tap `ggrassia/tap` e propone di installare il cask con una finestra "Install <cask>?" che avvisa che il cask viene da `ggrassia/tap`, non da Homebrew, e che installarlo autorizza Homebrew a eseguire il suo codice su questo Mac. In alternativa puoi incollare `ggrassia/tap` (o l'URL `https://github.com/GGrassia/homebrew-tap`), cliccare **Add Tap**, scegliere il cask dalla sezione **Taps** e cliccare **Install**: in questo caso compare l'avviso "Trust and install <cask> from ggrassia/tap?".
5. Clicca **Install** per confermare. Da quel momento Homebrew è autorizzato a caricare il cask ed eseguire il suo script di compilazione su questo Mac.
6. Attendi il completamento. Per i cask che compilano in locale, come `rawarch` e `quickstoragerm`, la prima installazione richiede alcuni minuti (circa 4-5 minuti per `rawarch`, qualche minuto per `quickstoragerm`): CaskHub mostra lo stato, ma può restare a lungo sulla fase di installazione senza messaggi nuovi, ed è normale. Non chiudere CaskHub durante la compilazione.
   - Se l'app da installare è aperta, chiudila e riprova: Homebrew si ferma per non sovrascrivere un'app in uso.
   - Se macOS chiede il permesso **App Management**, abilitalo in Impostazioni di Sistema → Privacy e Sicurezza → App Management per CaskHub (o per il Terminale, se usi Homebrew da riga di comando), poi riprova.
   - Se CaskHub segnala che il tap non è affidabile per le dipendenze del cask, esegui una volta da Terminale `brew trust ggrassia/tap` e riprova da CaskHub.
   - Al primo avvio di `quickstoragerm` macOS può chiedere il permesso **Rete locale**: consentilo, altrimenti l'app non riesce a raggiungere il tablet.
7. Al termine l'app è in `/Applications`. La trovi anche in CaskHub sotto **Taps** e **Library → Installed**.

### Aggiornare e disinstallare con CaskHub

- CaskHub aggiorna periodicamente i tap e controlla gli aggiornamenti con `brew outdated`. Quando esce una nuova versione di un cask, questo compare in **Library → Updates**: clicca **Update** e attendi l'eventuale nuova compilazione locale. Puoi forzare il controllo dei tap con **Refresh Taps** nella sezione Taps o **Refresh Updates** in Updates.
- Per disinstallare, seleziona il cask in **Taps** o **Library → Installed** e scegli **Uninstall**. Se CaskHub propone **Trust and Uninstall**, significa che Homebrew non ha più fiducia nel tap: la conferma serve a completare la disinstallazione.
- CaskHub permette anche di bloccare gli aggiornamenti di un cask (**Pin**) e di gestire i tap di terze parti come qualsiasi altro cask Homebrew.
- Gli aggiornamenti vengono rilevati confrontando la `version` del cask: quando pubblico una nuova versione di un pacchetto aggiorno sempre la `version`, non solo il commit `revision`.

## Installazione da Terminale

Requisiti: macOS e Homebrew.

```bash
brew tap ggrassia/tap
brew trust ggrassia/tap          # Homebrew 7 richiede di fidarsi esplicitamente dei tap di terze parti
```

Su versioni più vecchie di Homebrew senza il comando `brew trust`, salta quella riga: Homebrew chiede conferma al momento dell'installazione. Fidarsi dell'intero tap copre sia i cask sia le formule usate come dipendenze.

Cask:

```bash
brew install --cask ggrassia/tap/rawarch
brew install --cask ggrassia/tap/quickstoragerm
```

Formule:

```bash
brew install ggrassia/tap/licmt
brew install ggrassia/tap/openzl
```

### Aggiornare, reinstallare e disinstallare

```bash
brew update && brew upgrade --cask rawarch     # oppure: brew upgrade
brew update && brew upgrade --cask quickstoragerm
brew reinstall --cask rawarch                  # ricompila l'app da zero
brew reinstall --cask quickstoragerm
brew uninstall --cask rawarch
brew uninstall --cask quickstoragerm
brew autoremove                                # facoltativo: rimuove le dipendenze non più usate
```

Per le formule valgono gli stessi comandi con `--formula` (o senza opzione).

### Se l'app è aperta

Durante l'installazione o l'aggiornamento di un cask, se l'app è in esecuzione Homebrew si ferma e chiede di chiuderla prima di continuare. Durante la disinstallazione Homebrew prova a chiuderla automaticamente. macOS può chiedere il permesso **App Management** al Terminale (o a CaskHub) per modificare un'app in `/Applications`: si abilita in Impostazioni di Sistema → Privacy e Sicurezza → App Management.

### Migrazione dalla vecchia formula rawarch (solo CLI)

Nelle versioni precedenti `rawarch` era una formula Homebrew che installava solo un comando da terminale. Ora è un cask che installa `Rawarch.app` in `/Applications`. Se hai ancora la vecchia formula, rimuovila prima di passare al cask:

```bash
brew uninstall --formula rawarch
brew autoremove                 # rimuove python@3.13 e le altre dipendenze rimaste
rm -f "$(brew --prefix)/bin/rawarch"   # solo se il vecchio symlink è rimasto
brew update && brew install --cask ggrassia/tap/rawarch
```

Controlla che non sia più avanzato niente: `brew list --versions rawarch` non deve stampare nulla.

## Come funzionano i cask di questo tap

- I cask di `rawarch` e `quickstoragerm` usano un URL git con `revision:`: il commit pinna esattamente i sorgenti e git ne verifica l'integrità, per questo non c'è un `sha256` dell'archivio (Homebrew mostra un avviso "No checksum defined", è innocuo).
- Il cask di `rawarch` esegue uno script di compilazione locale (`preflight_steps`) che installa le dipendenze di build in una cartella privata, compila l'app con PyInstaller e la installa in `/Applications` tramite l'artifact `app`. Le dipendenze di build sono `python@3.12`, `expat`, `licmt` e `openzl`. Non viene installato nessun comando da terminale: solo l'app in Applicazioni.
- Il cask di `quickstoragerm` dipende dalla formula `go` e usa `packaging/build-homebrew.sh`: compila CLI e GUI con Go/Fyne in una cache temporanea dentro lo staged tree, genera `QuickStorageRM.app` (con `NSLocalNetworkUsageDescription` per il permesso Rete locale) e la installa in `/Applications`. Anche qui non viene installato nessun comando da terminale.
- Poiché le app sono compilate sul Mac dell'utente non hanno la quarantena di Gatekeeper e si aprono al doppio clic, anche se non sono firmate con un Developer ID. Su Apple Silicon compilano per arm64, su Intel per x86-64.
- La prima installazione è più lenta delle app Homebrew normali: per `rawarch` scarica le wheel da PyPI e compila `zli` e `licmt`, per `quickstoragerm` scarica le dipendenze Go/Fyne e la CLI di Fyne, quindi richiede qualche minuto. Le installazioni successive sono più rapide ma ogni aggiornamento ricompila l'app.
- Le app compilate includono l'icona del progetto (`packaging/Rawarch.icns` per Rawarch, `assets/icon.png` per QuickStorageRM); per Rawarch i test di fumo vengono eseguiti prima di considerare la build riuscita.

## Formule

- **`licmt`** viene compilato sul Mac e, prima di installarlo, Homebrew esegue i test di riproducibilità e di conformità del bitstream: se falliscono, l'installazione si ferma. Essendo compilato in locale non serve nessuna firma Apple e Gatekeeper non lo blocca.
- **`openzl`** installa la CLI `zli` di OpenZL v0.3.0, compilata in locale con zstd, lz4 e xgboost inclusi come submodule. È la dipendenza di build e il codec predefinito di `rawarch`.
- Le formule sono pensate per macOS con Homebrew; per altri sistemi segui i README dei rispettivi progetti.

## Manutenzione del tap

Struttura del repository:

- `Casks/<nome>.rb`: cask per app macOS.
- `Formula/<nome>.rb`: formule per strumenti da riga di comando.
- `README.md`: questo documento, con la tabella dei pacchetti.

Per pubblicare una nuova versione di un cask:

1. Fai commit e push della nuova versione nel repository del progetto.
2. In `Casks/<nome>.rb`: aggiorna **sempre** `version` e aggiorna `revision:` (commit sha) nell'URL git, oppure `url` + `sha256` se il progetto distribuisce un archivio preconfezionato.
3. Verifica il cask con `brew style Casks/<nome>.rb` e `brew reinstall --cask ggrassia/tap/<nome>`.
4. Aggiorna la tabella qui sopra se cambiano nome, descrizione o sorgente.

Per una nuova formula: aggiungi `Formula/<nome>.rb` con URL git pinned a tag/revision (oppure tarball + `sha256`), test `brew install`/`brew test` e aggiungi la riga alla tabella.

Per aggiornare la lista dei pacchetti in CaskHub non serve altro: CaskHub legge il tap da `ggrassia/tap`; perché rilevi un aggiornamento è però necessario che cambi la `version` del cask.

## Note

Questo è un tap personale, non un tap ufficiale Homebrew. I pacchetti sono compilati in locale e non firmati con un Developer ID Apple; il codice di rawarch, quickstoragerm e licmt è in gran parte vibe-coded (vedi i rispettivi README). Fidati dei test, non dell'autore.
