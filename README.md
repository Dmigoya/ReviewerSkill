# pr-change-reviewer

Skill de Codex para revisar cambios nuevos de un Pull Request usando solo el diff entre la base y la rama actual. El foco es detectar malas practicas, errores, riesgos y regresiones, y devolver una lista clara de cambios sugeridos.

## Instalacion

Opcion por proyecto:

```bash
mkdir -p .agents/skills
ln -s /ruta/al/repo/pr-change-reviewer .agents/skills/pr-change-reviewer
```

Opcion global (para todos los proyectos):

```bash
mkdir -p ~/.agents/skills
ln -s /ruta/al/repo/pr-change-reviewer ~/.agents/skills/pr-change-reviewer
```

Reinicia Codex si no aparece el skill en la lista.

## Uso

En Codex, invoca el skill con:

```
$pr-change-reviewer
```

Opcionalmente, puedes generar el diff con el script incluido:

```bash
./pr-change-reviewer/scripts/pr_diff.sh
./pr-change-reviewer/scripts/pr_diff.sh --name-only
```

## Estructura

- `pr-change-reviewer/SKILL.md`: instrucciones principales del skill
- `pr-change-reviewer/references/review_checklist.md`: checklist de revision
- `pr-change-reviewer/scripts/pr_diff.sh`: helper para obtener diffs
