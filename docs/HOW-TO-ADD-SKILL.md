# Cómo añadir una nueva skill

## 1. Encontrar skills relevantes

Busca en GitHub con estos filtros:

```
topic:claude-skill
topic:claude-code-skill
topic:claude-code in:readme "SKILL.md"
```

Ejemplos de búsquedas directas:
- `https://github.com/search?q=topic%3Aclaude-skill&type=repositories`
- `https://github.com/search?q=SKILL.md+claude-code&type=repositories`

## 2. Evaluar si una skill es de calidad

Una buena skill cumple al menos 3 de estos criterios:

| Criterio | Cómo comprobarlo |
|----------|-----------------|
| Tiene `SKILL.md` en la raíz | `ls` del repo |
| El `SKILL.md` tiene frontmatter válido | campos `name` y `description` presentes |
| Tiene ejemplos de uso | sección `## Examples` o `## Usage` |
| Está mantenida (commits recientes) | `git log --oneline -5` |
| Tiene descripción en GitHub | campo About del repo |

Frontmatter mínimo válido en `SKILL.md`:
```yaml
---
name: mi-skill
description: Qué hace esta skill en una línea
---
```

## 3. Usar `install-skill.sh`

```bash
# Sintaxis
./scripts/install-skill.sh <url-repo> <categoria>

# Ejemplo
./scripts/install-skill.sh https://github.com/usuario/mi-skill design
```

El script:
1. Valida que la categoría existe
2. Añade el repo como submódulo en `skills/<categoria>/<nombre-repo>/`
3. Intenta actualizar la tabla del README con la descripción del repo

## 4. Crear una skill propia desde cero

Estructura mínima:

```
mi-skill/
├── SKILL.md          # definición de la skill (obligatorio)
└── README.md         # documentación para humanos (recomendado)
```

`SKILL.md` mínimo:

```markdown
---
name: mi-skill
description: Hace X cuando Y en proyectos Z
version: 1.0.0
author: tu-usuario
tags: [categoria, subtema]
---

# Mi Skill

## Cuándo usar esta skill
Describe el trigger: qué debe detectar Claude para activarla.

## Comportamiento
Describe qué hace Claude cuando la skill está activa.

## Examples

### Ejemplo 1
**Input:** ...
**Output:** ...
```

Una vez creada, publícala en GitHub y añádela con `install-skill.sh`.

## 5. Repos parciales (subdirectorios) {#repos-parciales}

Para repos grandes donde solo interesa un subdirectorio (como `anthropics/claude-code`):

```bash
# Clona solo el subdirectorio con sparse-checkout
git clone --filter=blob:none --sparse https://github.com/anthropics/claude-code.git \
  skills/design/claude-code-partial

cd skills/design/claude-code-partial
git sparse-checkout set plugins/frontend-design
```

Esto descarga solo los archivos del subdirectorio indicado sin clonar el repo completo.

> **Nota:** Los repos sparse no son submódulos estándar y no se actualizan con `sync-all.sh`. Requieren `git pull` manual dentro del directorio.
