---
name: pr-change-reviewer
description: Revisar cambios nuevos de una rama (PR) usando solo el diff entre base y HEAD para detectar malas practicas, errores, riesgos y regresiones. Usar cuando el usuario pida una revision de PR, una revision de cambios recientes, o una lista de fixes sugeridos sobre el diff de una rama actual.
---

# PR Change Reviewer

## Overview

Revisar un Pull Request basado solo en los cambios nuevos de la rama actual y entregar una lista clara de problemas y cambios sugeridos para que el usuario decida aplicar o rechazar.

## Flujo de revision del PR

1. Identificar el contexto de Git.
- Obtener rama actual con `git rev-parse --abbrev-ref HEAD`.
- Determinar la rama base del PR. Usar `git symbolic-ref refs/remotes/origin/HEAD` para inferir la default branch si el usuario no la indica.
- Si hay duda sobre la base, preguntar por `main`, `master`, `develop` u otra rama.

2. Aislar los cambios nuevos del PR.
- Calcular merge-base con `git merge-base <base> <head>`.
- Obtener el diff del PR con `git diff --unified=0 <base>...<head>`.
- Obtener lista de archivos cambiados con `git diff --name-only <base>...<head>`.
- Revisar solo lineas agregadas/modificadas del diff. No revisar el archivo completo si no esta en el diff.
 - Alternativa rapida: usar `scripts/pr_diff.sh` para generar el diff o la lista de archivos.

3. Filtrar ruido cuando aplique.
- Saltar archivos generados, lockfiles, vendored, build output o cambios puramente de formato si el usuario lo pide.
- Si el diff es masivo, pedir un foco (seguridad, performance, API, etc.).

4. Revisar cambios con enfoque en riesgos.
- Evaluar solo lo que cambia: logica, validaciones, manejo de errores, seguridad, concurrencia, performance, compatibilidad y contratos de API.
- Evitar comentarios de estilo si no impactan el comportamiento.
- Usar la lista de chequeo en `references/review_checklist.md` para priorizar hallazgos.

5. Generar salida accionable.
- Entregar una lista de cambios sugeridos.
- Cada item debe incluir: archivo, rango de lineas (si hay), problema, impacto, recomendacion y una propuesta concreta cuando sea posible.
- Si no hay suficiente contexto, hacer una pregunta breve antes de recomendar un cambio.

## Formato de salida

Usar una lista plana con items numerados, organizada en dos secciones:

**Cambios sugeridos**
1. Archivo: `path`
- Lineas: `Lx-Ly` (o `n/a` si no se puede inferir)
- Problema: ...
- Impacto: ...
- Recomendacion: ...
- Cambio sugerido: (opcional, snippet o diff minimo)

**Preguntas (si falta contexto)**
1. Archivo: `path`
- Lineas: `Lx-Ly` (o `n/a`)
- Duda: ...
- Motivo: ...

## Notas de calidad

- Enfocar la revision en problemas de comportamiento, seguridad y mantenimiento.
- Evitar opiniones subjetivas sin impacto tecnico.
- Mantener tono claro y directo.

## Recursos

### references/
- `review_checklist.md`: lista de chequeo para categorizar problemas y riesgos.
