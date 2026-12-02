# homebrew-tap

Formule Homebrew per [rawarch](https://github.com/GGrassia/rawarch), [licmt](https://github.com/GGrassia/licmt) e
[OpenZL](https://github.com/facebook/openzl) (la sua CLI `zli` è il codec predefinito di rawarch).

## Installazione

```bash
brew tap ggrassia/tap
brew trust ggrassia/tap          # Homebrew richiede di fidarsi esplicitamente dei tap di terze parti
brew install ggrassia/tap/rawarch   # installa anche licmt e openzl (zli)
```

licmt viene compilato sul tuo Mac e, prima di installarlo, Homebrew esegue i test di riproducibilità e di
conformità del bitstream: se falliscono, l'installazione si ferma. Essendo compilato in locale, non serve
nessuna firma Apple e Gatekeeper non lo blocca.

zli (OpenZL v0.3.0) viene compilato anch'esso in locale, con zstd, lz4 e xgboost inclusi come submodule; serve
cmake, che Homebrew installa da sé. La prima installazione richiede qualche minuto.

Aggiornamenti: `brew update && brew upgrade rawarch licmt openzl`.

## Nota

Il codice di rawarch e licmt è vibe-coded (vedi i rispettivi README). Fidati dei test, non dell'autore.

## Pubblicare una nuova versione (per me)

1. Nel repo del progetto: commit, `git tag vX.Y.Z`, `git push origin main vX.Y.Z`.
2. Qui: aggiorna `tag:` e `revision:` (`git rev-list -n1 vX.Y.Z`) nella formula, commit e push.
