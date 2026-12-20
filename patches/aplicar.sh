#!/usr/bin/env bash
# Aplica los parches del port de 32 bits (ARMv7) sobre el codigo original de sm64coopdx.
#
#   bash patches/aplicar.sh                    -> aplica los parches base (0001 a 0007) en orden
#   bash patches/aplicar.sh archivo.patch ...  -> aplica solo esos archivos
#
# Si un parche no encaja (por ejemplo, porque el codigo original cambio), se detiene
# y muestra cual fallo. No deja cambios a medias en ese parche.
set -euo pipefail

DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

FILES=()
if [ "$#" -gt 0 ]; then
  for f in "$@"; do FILES+=("$(realpath "$f")"); done
else
  for f in "$DIR"/[0-9][0-9][0-9][0-9]-*; do FILES+=("$f"); done
fi

cd "$DIR/.."   # raiz del repositorio

for f in "${FILES[@]}"; do
  echo ">> $(basename "$f")"
  git apply --whitespace=nowarn "$f"
done
echo "Listo: $(echo "${#FILES[@]}") parche(s) aplicado(s)."
