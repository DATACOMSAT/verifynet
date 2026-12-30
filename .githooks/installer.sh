#!/usr/bin/env bash
# DATACOMSAT — installe les hooks versionnés dans une copie neuve du dépôt.
# Usage : bash .githooks/installer.sh   (depuis n'importe où dans le dépôt)
set -euo pipefail
here="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)"
root="$(git -C "$here" rev-parse --show-toplevel)"
cd "$root"
chmod +x .githooks/pre-commit .githooks/pre-push .githooks/commit-msg .githooks/installer.sh 2>/dev/null || true
git config core.hooksPath .githooks
if [ -z "${DATACOMSAT_OUTILS-}" ]; then
  echo "installer.sh: DATACOMSAT_OUTILS non défini. Définir cette variable avec le chemin absolu du dossier des outils anti-fuite. Installation bloquée." >&2
  exit 2
fi
case "$DATACOMSAT_OUTILS" in
  /*) ;;
  *) echo "anti-fuite: DATACOMSAT_OUTILS doit être un chemin absolu. Blocage." >&2; exit 2 ;;
esac
dir=$DATACOMSAT_OUTILS
checker=$dir/anti-fuite.sh
if [ ! -x "$checker" ]; then
  echo "ATTENTION : contrôleur anti-fuite absent ($checker). Les commits et push seront bloqués." >&2
fi
for h in pre-commit pre-push commit-msg; do
  [ -x ".githooks/$h" ] || { echo "hook .githooks/$h absent ou non exécutable" >&2; exit 2; }
done
echo "Hooks versionnés activés : core.hooksPath=$(git config core.hooksPath)"
echo "Rappel : les hooks restent contournables (--no-verify). Avant toute publication, lancer :"
echo "  bash $dir/verif-avant-publication.sh $root"
