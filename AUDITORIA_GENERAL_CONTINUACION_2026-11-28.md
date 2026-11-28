# Mercaholguín — auditoría general y continuación

Fecha: 28 de noviembre de 2026. Esta nota separa lo comprobado de lo pendiente; no declara el producto listo para producción.

## Estado real

- El ZIP de fuente contiene una aplicación Next.js 15 / React 19 / TypeScript y 22 migraciones SQL.
- Las comprobaciones estáticas (`npm run check:static`) y léxicas de las 22 migraciones terminan correctamente.
- No se ha podido completar `npm install`, `npm run lint` ni `npm run build` en este entorno por falta de dependencias disponibles y fallos de conectividad al registro npm. La verificación TypeScript global no sustituye una compilación con las dependencias del proyecto.
- El proyecto Supabase principal continúa sin tablas ni migraciones aplicadas. No se ha modificado su esquema, autenticación ni almacenamiento.
- La fuente no está integrada completamente en GitHub; el ZIP no se ha podido transferir mediante el conector disponible. Los documentos y archivos de estado remotos no equivalen a tener el código completo en el repositorio.
- No hay despliegue, variables de entorno configuradas, proveedor SMS, notificaciones externas ni pagos reales.

## Revisión técnica ampliada

1. Las 22 migraciones tienen numeración continua y pasan el analizador léxico local (delimitadores, comillas y paréntesis). Esto no es un parser PostgreSQL y no demuestra que el SQL ejecute correctamente.
2. La migración base declara RLS en las 12 tablas principales. La auditoría estática encuentra concesiones explícitas de privilegios y `search_path` fijado en las funciones `SECURITY DEFINER` detectadas.
3. Las migraciones posteriores incorporan protecciones relevantes: revisión manual de pagos, estados restringidos, suspensión de tiendas, idempotencia de checkout, hashes SHA-256 para códigos de entrega, límites de intentos y exigencia del teléfono verificado en solicitudes a domicilio.
4. Se añadió `supabase/POST_MIGRATION_SECURITY_AUDIT.sql`, un conjunto de consultas de solo lectura para revisar RLS, políticas, privilegios efectivos, funciones privilegiadas, tablas privadas, Storage y extensiones una vez que exista un entorno de pruebas aislado.

## Riesgos y trabajo pendiente antes de abrir el servicio

- Ejecutar las migraciones en una base aislada PostgreSQL/Supabase y corregir cualquier error real de sintaxis, dependencias, tipos o permisos.
- Probar RLS con cuentas separadas: cliente A, cliente B, vendedor A, vendedor B y administrador. Comprobar lectura cruzada, modificación ajena, roles y suspensión.
- Verificar privilegios efectivos de `anon`, `authenticated` y `service_role` después de migrar; no asumir que los privilegios predeterminados son iguales para objetos creados por roles distintos.
- Crear y configurar buckets privados de Storage, límites de tamaño/MIME y políticas; las políticas SQL por sí solas no crean buckets.
- Probar flujos de autenticación, OTP SMS, recuperación de contraseña, checkout concurrente, pagos manuales, devolución de inventario, entrega y límites de intentos.
- Completar persistencia real de todos los módulos que aún se apoyan en demostración/localStorage; comprobar que datos de usuarios distintos no se mezclen en el mismo dispositivo.
- Definir moneda y precios: el esquema actual restringe la moneda a CUP; no hay conversión USD implementada.
- Implementar un backend/cola real para avisos al vendedor y servicio de Mercaholguín a domicilio; hoy la cola no significa que el mensaje externo se haya enviado.
- Revisar textos de privacidad, términos, moderación, reclamaciones, protección de datos y operación legal/local antes del lanzamiento.
- Ejecutar lint, build y pruebas en CI después de integrar el código fuente completo y un lockfile reproducible.

## Decisión operativa

No aplicar las 22 migraciones al proyecto Supabase principal todavía. No configurar pagos, suscripciones, cobros, SMS de pago ni despliegues de pago sin autorización expresa. La siguiente etapa segura es integrar la fuente completa en GitHub, obtener una instalación reproducible y disponer de una base aislada para ejecutar las migraciones y pruebas de permisos.


## Revisión adicional de privacidad de sesiones

En la copia local integrada se detectó y corrigió un riesgo de exposición visual en dispositivos compartidos: al cambiar de cuenta, se vacían en memoria pedidos, códigos de entrega, información de tienda y paneles administrativos de la sesión anterior antes de cargar la nueva. Se añadió una comprobación estática para proteger esta limpieza. Esta corrección está en el ZIP de fuente actualizado; todavía no está integrada en el árbol de código de GitHub porque la transferencia binaria del ZIP no está disponible mediante la conexión actual.
