# Estado y auditoría inicial de Supabase — Mercaholguín

Fecha de comprobación: 2026-11-27/28
Proyecto: `vzqddfzwogggbcrqcbra`
Región: `us-east-2`
Estado de plataforma observado: `ACTIVE_HEALTHY`
PostgreSQL: `17.12`

## Resultado comprobado

La conexión al proyecto funciona. Las consultas fueron de solo lectura; no se aplicaron migraciones ni se modificó el esquema.

Inventario del proyecto:
- Tablas de aplicación en `public`: 0.
- Vistas en `public`: 0.
- Políticas RLS en `public`: 0.
- Funciones propias en `public`: 0.
- Usuarios Auth: 0.
- Buckets de Storage: 0.
- Historial de migraciones de aplicación: 0.

Las tablas de sistema de Supabase (por ejemplo `auth.users`) sí existen; el inventario anterior se refiere a objetos de la aplicación.

## Advisors

- Seguridad: sin hallazgos.
- Rendimiento: sin hallazgos.
- Salud: sin hallazgos.

**Interpretación importante:** estos resultados no certifican la seguridad de Mercaholguín. La base todavía no contiene sus tablas, funciones, políticas ni buckets; los advisors no tienen todavía los objetos de la aplicación que deben auditar.

## Cuaderno de auditoría guardado en Supabase

Se creó un cuaderno de consultas de solo lectura y se ejecutaron todas sus consultas correctamente:
[Mercaholguín — auditoría inicial de seguridad](https://supabase.com/dashboard/project/vzqddfzwogggbcrqcbra/explorer/notebook/c8198620-9687-46cf-a40b-81c2616c911b)

Incluye inventario de tablas y estado RLS, políticas públicas, funciones `SECURITY DEFINER`, buckets y resumen del entorno. Todas las consultas devolvieron el resultado esperado para una base vacía.

## Revisión preliminar de las migraciones del ZIP

La fuente local contiene 22 migraciones numeradas. La revisión estática previa detectó:
- La migración inicial crea 12 tablas de aplicación y activa RLS en esas 12 tablas.
- La segunda define políticas RLS para objetos de Storage.
- Las migraciones posteriores restringen explícitamente la ejecución de varias funciones privilegiadas y conceden ejecución a `authenticated` donde corresponde.
- La migración 018 mantiene `checkout_requests` privada, con RLS y privilegios revocados.
- La migración 022 limita la inserción de solicitudes de entrega a perfiles con teléfono verificado.

Esto es una inspección del texto SQL, no una ejecución ni una prueba de permisos.

## Punto importante: Data API y GRANT explícitos

El changelog oficial de Supabase registra que, desde el 30 de octubre de 2026, las tablas nuevas ya no reciben automáticamente exposición a las Data/GraphQL APIs. Por eso no basta con crear tablas y activar RLS: la aplicación necesita los `GRANT` mínimos que correspondan, además de políticas RLS.

La migración `001_core_schema.sql` ya contiene varios `GRANT` explícitos para las tablas principales y RPC. Aun así, cuando se integre la fuente hay que revisar objeto por objeto que cada tabla, secuencia y función tenga exactamente los privilegios requeridos, sin abrir acceso anónimo innecesario. La documentación oficial explica la diferencia entre privilegios SQL y RLS:

También se inspeccionaron los privilegios predeterminados de PostgreSQL mediante `pg_default_acl` y `aclexplode`. Para objetos creados por el rol `postgres`, el proyecto no muestra privilegios CRUD predeterminados para `anon` ni `authenticated`; sí aparecen privilegios auxiliares de tabla (TRUNCATE/REFERENCES/TRIGGER/MAINTAIN), que deben revisarse al validar el conjunto efectivo de permisos. Hay ACL predeterminadas diferentes para objetos cuyo creador es `supabase_admin`, por lo que no se debe asumir que todos los objetos reciben los mismos permisos: después de ejecutar las migraciones en pruebas hay que comprobar los GRANT efectivos de cada objeto y que la ejecución se haga con el rol previsto.
- https://supabase.com/docs/guides/api/securing-your-api
- https://supabase.com/docs/guides/database/secure-data
- https://supabase.com/changelog/45329-breaking-change-tables-not-exposed-to-data-and-graphql-api-automatically

## Decisiones de seguridad tomadas

1. No aplicar las 22 migraciones al proyecto principal vacío sin una base aislada de pruebas.
2. No crear tablas de ensayo ni usuarios falsos en este proyecto principal.
3. No crear buckets ni habilitar proveedores SMS/WhatsApp.
4. No recuperar ni mostrar claves privadas. La clave `service_role` nunca debe ir al frontend.
5. Después de una ejecución aislada, revisar RLS con cuentas separadas (cliente, dos vendedores y administrador), Storage, RPC, grants y advisors.

## Próximo paso técnico

La validación siguiente debe hacerse sobre una base PostgreSQL/Supabase aislada y sin coste no autorizado. Si no existe un entorno de prueba gratuito y disponible, se debe mantener intacto este proyecto hasta poder validar las migraciones con seguridad.
