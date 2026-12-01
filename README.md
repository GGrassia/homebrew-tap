# homebrew-tap

Formule Homebrew per [rawarch](https://github.com/GGrassia/rawarch) e [licmt](https://github.com/GGrassia/licmt).

## Installazione

```bash
brew tap ggrassia/tap
brew trust ggrassia/tap          # Homebrew richiede di fidarsi esplicitamente dei tap di terze parti
brew install ggrassia/tap/rawarch   # installa anche licmt
```

licmt viene compilato sul tuo Mac e, prima di installarlo, Homebrew esegue i test di riproducibilità e di
conformità del bitstream: se falliscono, l'installazione si ferma. Essendo compilato in locale, non serve
nessuna firma Apple e Gatekeeper non lo blocca.

Aggiornamenti: `brew update && brew upgrade rawarch licmt`.

## Nota

Il codice di rawarch e licmt è vibe-coded (vedi i rispettivi README). Fidati dei test, non dell'autore.

## Pubblicare una nuova versione (per me)

1. Nel repo del progetto: commit, `git tag vX.Y.Z`, `git push origin main vX.Y.Z`.
2. Qui: aggiorna `tag:` e `revision:` (`git rev-list -n1 vX.Y.Z`) nella formula, commit e push.
