# homebrew-tap

Cask Homebrew per [rawarch](https://github.com/GGrassia/rawarch) e formule per
[licmt](https://github.com/GGrassia/licmt) e [OpenZL](https://github.com/facebook/openzl) (la sua CLI `zli` è il codec
predefinito di rawarch).

## Installazione

```bash
brew tap ggrassia/tap
brew trust ggrassia/tap          # Homebrew richiede di fidarsi esplicitamente dei tap di terze parti
brew install --cask ggrassia/tap/rawarch
```

Il cask **compila `Rawarch.app` in locale** dai sorgenti (con PyInstaller, in un virtualenv temporaneo) e lo installa
in `/Applications`. Usa `python@3.12`, `licmt` e `openzl` (`zli`) come dipendenze di build; la prima installazione
scarica le wheel da PyPI e compila `zli`, quindi richiede qualche minuto. Non viene installato nessun comando da
terminale: solo l'app in Applicazioni.

L'URL del cask è git con `revision:`: il commit pinna esattamente i sorgenti e git ne verifica l'integrità, per questo
non c'è un `sha256` dell'archivio.

Poiché l'app è compilata sul Mac dell'utente non ha la quarantena di Gatekeeper e si apre al doppio clic, anche se non
è firmata con un Developer ID. Su Apple Silicon compila per arm64, su Intel per x86-64.

Se `Rawarch.app` è aperto, l'installazione/aggiornamento si ferma e chiede di chiuderlo prima di continuare.
macOS può chiedere il permesso *App Management* al terminale per aggiornare l'app in `/Applications` (Impostazioni di
Sistema → Privacy e Sicurezza → App Management).

### Aggiornare

1. Chiudi `Rawarch.app`.
2. `brew update && brew upgrade --cask rawarch` (oppure `brew reinstall --cask rawarch` per ricompilarla).

### Disinstallare

```bash
brew uninstall --cask rawarch
brew autoremove                 # facoltativo: rimuove python@3.12, licmt e openzl se non servono più
```

### Chi aveva installato la vecchia formula (solo CLI)

La formula `rawarch` è stata sostituita dal cask. Rimuovi prima la vecchia formula, poi installa l'app:

```bash
brew uninstall --formula rawarch
brew autoremove                 # rimuove python@3.13 e le altre dipendenze rimaste
rm -f "$(brew --prefix)/bin/rawarch"   # solo se il vecchio symlink è rimasto
brew update && brew install --cask ggrassia/tap/rawarch
```

Controlla che non sia più avanzato niente: `brew list --versions rawarch` non deve stampare nulla.

## Icona

L'icona in `packaging/Rawarch.icns` viene usata automaticamente come icona
dell'app. In alternativa si può aggiungere al cask un `postflight_steps`/`preflight_steps` per copiarla.

## Pubblicare una nuova versione (per me)

1. Nel repo rawarch: commit e push su `main`.
2. Qui in `Casks/rawarch.rb`: aggiorna `version` e `revision` (commit sha) nell'URL git (oppure `url` + `sha256`).

## Note

- `licmt` viene compilato sul tuo Mac e, prima di installarlo, Homebrew esegue i test di riproducibilità e di
  conformità del bitstream: se falliscono, l'installazione si ferma. Essendo compilato in locale, non serve
  nessuna firma Apple e Gatekeeper non lo blocca.
- `zli` (OpenZL v0.3.0) viene compilato anch'esso in locale, con zstd, lz4 e xgboost inclusi come submodule.
- Il codice di rawarch e licmt è vibe-coded (vedi i rispettivi README). Fidati dei test, non dell'autore.
