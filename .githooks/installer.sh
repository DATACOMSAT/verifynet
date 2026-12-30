#!/bin/sh
# DATACOMSAT — installe les hooks versionnés dans une copie neuve du dépôt.
# Usage : sh .githooks/installer.sh   (depuis n'importe où dans le dépôt)
set -eu
unset CDPATH
here=$(cd -- "$(dirname -- "$0")" && pwd -P)
# Dossier lu dans DATACOMSAT_OUTILS ; les empreintes du controleur restent figees.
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

verifier() {
  f="$dir/$1"
  if [ -L "$f" ] || [ ! -f "$f" ] || [ ! -r "$f" ]; then
    echo "anti-fuite: fichier du controleur absent ou invalide ($1). Blocage." >&2
    exit 2
  fi
  actual=$(/usr/bin/sha256sum "$f") || exit 2
  actual=$(printf '%s\n' "$actual" | /usr/bin/cut -d ' ' -f 1)
  if [ "$actual" != "$2" ]; then
    echo "anti-fuite: empreinte SHA-256 non conforme ($1). Blocage." >&2
    exit 2
  fi
}

verifier anti-fuite.sh 75e579c2166f81b694f17c1f32e2acbadd9013c5960167372f051f765e36fff6
verifier anti-fuite.py 27ef1d846d8aa40eccd5020b2fb052d3e10ac731a64d6cf9becfc5313333156c
verifier detect-unicode-invisible.py 56af2a219e20694032e0560887ea4c16b11fe583375000d76620fe142b3d76a3
verifier unicode-whitelist.json 1be8d05551f2e48dd70e59669a29e8e0050d281157b6922f15457bcbb7078274

if [ ! -x "$checker" ]; then
  echo "anti-fuite: script de controle non executable. Blocage." >&2
  exit 2
fi

# Le parent de .githooks est la racine ; Git peut definir GIT_DIR pendant un clone.
root=$(dirname -- "$here")
/usr/bin/git -C "$root" rev-parse --git-dir >/dev/null
cd "$root"
if [ -L .githooks ]; then
  echo ".githooks est un lien symbolique. Blocage." >&2
  exit 2
fi
for h in pre-commit pre-push commit-msg installer.sh; do
  if [ -L ".githooks/$h" ] || [ ! -f ".githooks/$h" ]; then
    echo "hook .githooks/$h absent ou invalide" >&2
    exit 2
  fi
done
chmod +x .githooks/pre-commit .githooks/pre-push .githooks/commit-msg .githooks/installer.sh
/usr/bin/git config core.hooksPath .githooks
for h in pre-commit pre-push commit-msg; do
  [ -x ".githooks/$h" ] || { echo "hook .githooks/$h absent ou non exécutable" >&2; exit 2; }
done
echo "Hooks versionnés activés : core.hooksPath=$(/usr/bin/git config core.hooksPath)"
echo "Rappel : les hooks restent contournables (--no-verify). Avant toute publication, lancer :"
echo "  $dir/release-locale.sh $root"
