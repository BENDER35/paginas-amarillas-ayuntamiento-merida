#!/bin/sh
# Espejo (mirror) automático BIDIRECCIONAL GitHub <-> GitLab (versión local).
#
# Hace pull de ambos remotos, fusiona en la rama actual y empuja a ambos,
# de modo que un commit hecho en GitHub llega a GitLab y viceversa.
# Pensado para cron/systemd (p. ej. cada 10 min) como respaldo de los
# workflows de CI de ambos lados (.github/workflows/espejo-gitlab.yml y
# el job mirror-github de .gitlab-ci.yml).
#
# Uso:
#   ./scripts/mirror-sync.sh           sincroniza main + tags en ambos sentidos
#   ./scripts/mirror-sync.sh --status  solo muestra el estado (sin empujar)
#
# Variables opcionales: GITHUB_URL, GITLAB_URL, RAMA (defecto: main)
set -eu
cd "$(dirname "$0")/.."
RAMA=${RAMA:-main}
GITHUB_URL=${GITHUB_URL:-https://github.com/BENDER35/paginas-amarillas-ayuntamiento-merida.git}
GITLAB_URL=${GITLAB_URL:-https://gitlab.com/BENDER_5000/paginas-amarillas-ayuntamiento-merida.git}

git remote get-url github >/dev/null 2>&1 || git remote add github "$GITHUB_URL"
git remote get-url gitlab  >/dev/null 2>&1 || git remote add gitlab  "$GITLAB_URL"

git fetch --quiet github "$RAMA"
git fetch --quiet gitlab "$RAMA"
# --force en tags: GitHub guarda la tag anotada y GitLab la misma tag sin el
# objeto anotado (apunta al mismo commit); sin --force el fetch de tags se
# rechaza ("sobrescribiría tag existente") y el script se detendría con set -e.
git fetch --quiet --force github --tags
git fetch --quiet --force gitlab --tags

GH=$(git rev-parse "github/$RAMA" 2>/dev/null || echo "-")
GL=$(git rev-parse "gitlab/$RAMA" 2>/dev/null || echo "-")
LOCAL=$(git rev-parse HEAD)
echo "GitHub  $RAMA: $GH"
echo "GitLab  $RAMA: $GL"
echo "Local   HEAD : $LOCAL"

if [ "${1:-}" = "--status" ]; then
  if [ "$GH" = "$GL" ]; then echo "ESTADO: GitHub y GitLab están sincronizados."; else echo "ESTADO: hay diferencias (ejecuta sin --status para sincronizar)."; fi
  exit 0
fi

# Integrar lo que falte en cada lado (si divergen, git merge intentará fusionar;
# si hay conflicto, avisa y no empuja nada roto).
for REMOTO in github gitlab; do
  if ! git merge-base --is-ancestor "$REMOTO/$RAMA" HEAD; then
    echo "Integrando $REMOTO/$RAMA en local..."
    if ! git merge --no-edit "$REMOTO/$RAMA"; then
      echo "ERROR: conflicto al fusionar $REMOTO/$RAMA. Resuélvelo a mano y vuelve a intentarlo."
      exit 1
    fi
  fi
done

echo "Empujando a GitHub y a GitLab..."
git push --quiet github "HEAD:$RAMA"
git push --quiet gitlab "HEAD:$RAMA"
git push --quiet --force github --tags || echo "Aviso: alguna tag no se pudo empujar a GitHub (¿ya existe con otro contenido?)."
git push --quiet --force gitlab --tags || echo "Aviso: alguna tag no se pudo empujar a GitLab (¿ya existe con otro contenido?)."
echo "OK: GitHub y GitLab sincronizados en $RAMA ($(git rev-parse --short HEAD))."
