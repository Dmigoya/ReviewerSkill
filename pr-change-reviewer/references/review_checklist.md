# Review Checklist

Usar esta lista para priorizar hallazgos sobre el diff del PR. Revisar solo lineas cambiadas.

## Correctness
- Logica nueva con casos limite no cubiertos.
- Condiciones invertidas, off-by-one, null/undefined no manejado.
- Cambios en contratos de funciones sin actualizar usos.

## Seguridad
- Validacion de entrada faltante.
- Sanitizacion/escaping incompleto.
- Exposicion de datos sensibles en logs o respuestas.

## Manejo de errores
- Errores ignorados o swallow.
- Reintentos sin limites o sin backoff.
- Mensajes de error ambiguos o sin contexto.

## Concurrencia y estado
- Races por estado compartido.
- Mutaciones no atomicas.
- Efectos secundarios no sincronizados.

## Performance
- Consultas o loops O(n^2) nuevos.
- Accesos repetidos a IO sin cache.
- Crecimiento de memoria por colecciones no acotadas.

## Compatibilidad y API
- Cambios en request/response sin versionado.
- Campos removidos o renombrados sin migracion.
- Headers o codigos HTTP incorrectos.

## Observabilidad
- Logs faltantes en paths criticos.
- Logs con ruido excesivo o datos sensibles.

## Testing
- Nueva logica sin cobertura.
- Tests existentes que deberian ajustarse por cambios en contratos.

## Configuracion y dependencias
- Variables de entorno nuevas sin defaults.
- Dependencias agregadas sin justificar o con riesgo.
