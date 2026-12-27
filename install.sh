#!/usr/bin/env bash
# Installe Mamie dans T3 Code : télécharge le code source de T3 Code,
# applique le patch de Mamie et construit une « interface personnalisée ».
#
#   ./install.sh                 # version de T3 Code prise en charge par défaut
#   T3_VERSION=0.1.18 ./install.sh
#
# Rien n'est modifié dans l'application T3 Code elle-même : tout est rangé
# dans ~/.mamie-t3code (ou dans $MAMIE_HOME).

set -euo pipefail

T3_VERSION="${T3_VERSION:-0.1.18}"
T3_VERSION="${T3_VERSION#v}"
MAMIE_HOME="${MAMIE_HOME:-$HOME/.mamie-t3code}"
T3_REPO_URL="https://github.com/pingdotgg/t3code.git"

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PATCH="$REPO_DIR/patches/mamie-v$T3_VERSION.patch"
SRC_DIR="$MAMIE_HOME/src"
FRONTEND_DIR="$MAMIE_HOME/frontend"

say() { printf '\n\033[1;35m👵 %s\033[0m\n' "$*"; }
die() { printf '\n\033[1;31m✖ %s\033[0m\n' "$*" >&2; exit 1; }

for cmd in git node npx; do
  command -v "$cmd" >/dev/null 2>&1 || die "« $cmd » est introuvable. Installe Git et Node.js (https://nodejs.org), puis relance."
done

if [ ! -f "$PATCH" ]; then
  available="$(cd "$REPO_DIR/patches" && ls mamie-v*.patch 2>/dev/null | sed -e 's/^mamie-v//' -e 's/\.patch$//' | tr '\n' ' ')"
  die "Pas de patch pour T3 Code v$T3_VERSION. Versions prises en charge : ${available:-aucune}"
fi

say "Je récupère T3 Code v${T3_VERSION}…"
if [ ! -d "$SRC_DIR/.git" ]; then
  mkdir -p "$MAMIE_HOME"
  git clone --quiet --depth 1 --branch "v$T3_VERSION" "$T3_REPO_URL" "$SRC_DIR"
else
  git -C "$SRC_DIR" fetch --quiet --depth 1 origin tag "v$T3_VERSION"
  git -C "$SRC_DIR" reset --quiet --hard
  git -C "$SRC_DIR" clean --quiet -fd apps/web/src
  git -C "$SRC_DIR" checkout --quiet --detach "v$T3_VERSION"
fi

say "J'enfile mes baskets (application du patch)…"
git -C "$SRC_DIR" apply --check "$PATCH" || die "Le patch ne s'applique pas sur T3 Code v$T3_VERSION."
git -C "$SRC_DIR" apply "$PATCH"

PACKAGE_MANAGER="$(cd "$SRC_DIR" && node -p "require('./package.json').packageManager || 'pnpm'")"

say "J'installe les dépendances (${PACKAGE_MANAGER}), ça peut prendre quelques minutes…"
(cd "$SRC_DIR" && npx --yes "$PACKAGE_MANAGER" install --frozen-lockfile)

say "Je construis l'interface…"
(cd "$SRC_DIR/apps/web" && npx --yes "$PACKAGE_MANAGER" run build)

rm -rf "$FRONTEND_DIR"
cp -R "$SRC_DIR/apps/web/dist" "$FRONTEND_DIR"

say "C'est prêt, mon poussin !"
cat <<EOF

  Dernière étape, dans T3 Code :
    Présentation → Utiliser une interface personnalisée…
    (en anglais : View → Use Custom Frontend…)
  puis choisis ce dossier :

    $FRONTEND_DIR

  Après une mise à jour de Mamie, relance ./install.sh puis
  Présentation → Recharger (Cmd+R).

EOF
