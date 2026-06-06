# Claude Skills Hub

Hub centralizado de skills para Claude Code, organizado por disciplina. Cada skill es un repo independiente añadido como submódulo git, lo que permite mantenerlo sincronizado con su origen.

## Tabla de Skills

| Skill | Categoría | Origen | Qué cubre | Cómo activarla |
|-------|-----------|--------|-----------|----------------|
| design-for-ai | design | [ryanthedev/design-for-ai](https://github.com/ryanthedev/design-for-ai) | Principios de diseño orientados a interfaces de IA | `skills/design/design-for-ai` |
| refactoring-ui-skill | design | [LovroPodobnik/refactoring-ui-skill](https://github.com/LovroPodobnik/refactoring-ui-skill) | Skill Claude Code basada en Refactoring UI | `skills/design/refactoring-ui-skill` |
| refactoring-ui-plugin | design | [gnurio/refactoring-ui-plugin](https://github.com/gnurio/refactoring-ui-plugin) | Plugin visual Refactoring UI para Claude Code | `skills/design/refactoring-ui-plugin` |
| web-design | design | [KAOPU-XiaoPu/web-design](https://github.com/KAOPU-XiaoPu/web-design) | Patrones y componentes de diseño web | `skills/design/web-design` |
| frontend-design-toolkit | design | [wilwaldon/Claude-Code-Frontend-Design-Toolkit](https://github.com/wilwaldon/Claude-Code-Frontend-Design-Toolkit) | Toolkit frontend para Claude Code | `skills/design/frontend-design-toolkit` |
| anydesign | design | [uxKero/anydesign](https://github.com/uxKero/anydesign) | Sistema de diseño universal para Claude | `skills/design/anydesign` |
| design-with-claude | design | [imsaif/design-with-claude](https://github.com/imsaif/design-with-claude) | Flujos de trabajo de diseño con Claude | `skills/design/design-with-claude` |
| libreUIUX | design | [HermeticOrmus/LibreUIUX-Claude-Code](https://github.com/HermeticOrmus/LibreUIUX-Claude-Code) | Librería UI/UX libre para Claude Code | `skills/design/libreUIUX` |
| awesome-claude-design | design | [VoltAgent/awesome-claude-design](https://github.com/VoltAgent/awesome-claude-design) | Colección curada de recursos de diseño para Claude | `skills/design/awesome-claude-design` |
| claude-design-skill | design | [jiji262/claude-design-skill](https://github.com/jiji262/claude-design-skill) | Skill de diseño general para Claude Code | `skills/design/claude-design-skill` |

> **Nota sobre `anthropics/claude-code`:** Este repo es masivo. Solo nos interesa el subdirectorio `plugins/frontend-design/`. No se añade como submódulo completo; ver [docs/HOW-TO-ADD-SKILL.md](docs/HOW-TO-ADD-SKILL.md#repos-parciales) para instrucciones de cómo extraer subdirectorios con `git sparse-checkout`.

---

## Cómo usar desde Claude Code

### Opción A: Symlink (recomendado)
```bash
# Clona este repo una sola vez
git clone https://github.com/alvarogpp12/claude-skills-hub ~/claude-skills-hub

# Crea el symlink para que Claude Code lo detecte
ln -s ~/claude-skills-hub/skills ~/.claude/skills
```

Luego en cualquier sesión de Claude Code las skills estarán disponibles en `~/.claude/skills/<categoria>/<skill>/`.

### Opción B: Copia directa
```bash
git clone --recurse-submodules https://github.com/alvarogpp12/claude-skills-hub ~/.claude/skills-hub
```

### Activar una skill en sesión
En Claude Code, referencia la skill directamente:
```
/skill skills/design/refactoring-ui-skill
```
O copia el `SKILL.md` de la skill a `~/.claude/skills/` para que esté disponible globalmente.

### Mantener las skills actualizadas
```bash
cd ~/claude-skills-hub
./scripts/sync-all.sh
```

---

## Roadmap

| Categoría | Estado | Skills previstas |
|-----------|--------|-----------------|
| design | ✅ activo | 10 skills instaladas |
| architecture | 🔜 pendiente | ADRs, system design, patrones DDD, microservicios |
| security | 🔜 pendiente | OWASP Top 10, auth patterns, secrets management, pentest checklists |
| crm | 🔜 pendiente | HubSpot, Salesforce, Shopify integrations |
| data | 🔜 pendiente | SQL avanzado, modelado dimensional, pipelines ETL |
| devops | 🔜 pendiente | CI/CD (GitHub Actions, GitLab), Terraform, observability (OTel, Grafana) |

---

## Estructura del repo

```
claude-skills-hub/
├── skills/
│   ├── design/          # UI/UX, sistemas de diseño, frontend
│   ├── architecture/    # patrones, ADRs, system design
│   ├── security/        # OWASP, auth, secrets, pentest
│   ├── crm/             # HubSpot, Salesforce, Shopify
│   ├── data/            # SQL, modelado, pipelines
│   └── devops/          # CI/CD, infra, observability
├── scripts/
│   ├── install-skill.sh # añade una skill como submódulo
│   └── sync-all.sh      # actualiza todos los submódulos
└── docs/
    └── HOW-TO-ADD-SKILL.md
```

---

## Contribuir

Ver [docs/HOW-TO-ADD-SKILL.md](docs/HOW-TO-ADD-SKILL.md).
