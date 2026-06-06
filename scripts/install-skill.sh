#!/usr/bin/env bash
# install-skill.sh — añade un repo como submódulo en skills/<categoria>/
# Uso: ./scripts/install-skill.sh <url-repo> <categoria>

set -euo pipefail

REPO_ROOT="$(cd "$(dirname "$0")/.." && pwd)"
VALID_CATEGORIES=(design architecture security crm data devops)

# ── Validación de argumentos ──────────────────────────────────────────────────
if [[ $# -lt 2 ]]; then
  echo "Uso: $0 <url-repo> <categoria>"
  echo "Categorías válidas: ${VALID_CATEGORIES[*]}"
  exit 1
fi

REPO_URL="$1"
CATEGORY="$2"

# Validar categoría
valid=false
for cat in "${VALID_CATEGORIES[@]}"; do
  [[ "$CATEGORY" == "$cat" ]] && valid=true && break
done

if [[ "$valid" == "false" ]]; then
  echo "Error: categoría '$CATEGORY' no existe."
  echo "Categorías válidas: ${VALID_CATEGORIES[*]}"
  exit 1
fi

# ── Derivar nombre corto del repo ────────────────────────────────────────────
REPO_NAME=$(basename "$REPO_URL" .git)
SUBMODULE_PATH="skills/${CATEGORY}/${REPO_NAME}"

if [[ -d "${REPO_ROOT}/${SUBMODULE_PATH}" ]]; then
  echo "El submódulo '${SUBMODULE_PATH}' ya existe. Saliendo."
  exit 0
fi

# ── Añadir submódulo ─────────────────────────────────────────────────────────
echo "→ Añadiendo submódulo: ${REPO_URL}"
echo "  Ruta: ${SUBMODULE_PATH}"

cd "$REPO_ROOT"
git submodule add "$REPO_URL" "$SUBMODULE_PATH"

# ── Extraer descripción del README del submódulo (si existe) ─────────────────
DESCRIPTION=""
for readme_file in "${SUBMODULE_PATH}/README.md" "${SUBMODULE_PATH}/SKILL.md"; do
  if [[ -f "$readme_file" ]]; then
    # Toma la primera línea que no sea un heading vacío
    DESCRIPTION=$(grep -m 1 -E '^[^#[:space:]]|^#{1,2} .+' "$readme_file" \
      | sed 's/^#\+[[:space:]]*//' | head -c 120 || true)
    [[ -n "$DESCRIPTION" ]] && break
  fi
done
[[ -z "$DESCRIPTION" ]] && DESCRIPTION="(sin descripción)"

# ── Actualizar README.md — insertar fila en la tabla ─────────────────────────
TABLE_ROW="| ${REPO_NAME} | ${CATEGORY} | [${REPO_NAME}](${REPO_URL}) | ${DESCRIPTION} | \`${SUBMODULE_PATH}\` |"

# Inserta la fila justo antes del cierre de la tabla (línea que empieza con "> **Nota")
if grep -q "^> \*\*Nota" "${REPO_ROOT}/README.md"; then
  # macOS-compatible sed
  sed -i '' "/^> \*\*Nota/i\\
${TABLE_ROW}
" "${REPO_ROOT}/README.md"
  echo "→ README.md actualizado con la nueva entrada."
else
  echo "Aviso: no se encontró el ancla en README.md. Añade manualmente:"
  echo "  ${TABLE_ROW}"
fi

echo "✓ Skill '${REPO_NAME}' instalada en ${SUBMODULE_PATH}"
