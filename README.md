# Mercaholguín

Marketplace local para Holguín, Cuba. Aplicación mobile-first construida con Next.js, React y TypeScript.

## Panel de tareas

Consulta el [plan maestro de trabajo](PLAN_DE_TRABAJO.md). Se actualiza a medida que cada tarea se completa y verifica.

## Estado del proyecto

Este repositorio es el espacio de trabajo autorizado para preparar y validar Mercaholguín. El código fuente y las 22 migraciones SQL están en proceso de incorporación. No está listo para operar con clientes reales.

## Requisitos

- Node.js 22 o superior
- npm
- Proyecto Supabase para pruebas de desarrollo

## Desarrollo local

```bash
npm install
npm run dev
```

## Seguridad y límites

- No subir archivos .env.local, claves privadas ni secretos.
- No exponer la clave service_role en el navegador.
- Las migraciones deben probarse primero en un entorno de desarrollo.
- No se han contratado proveedores externos ni activado pagos reales.
- No habilitar pedidos reales hasta completar pruebas de seguridad, permisos y compilación.

## Estado técnico verificado

Consulta el [estado actual de GitHub y Supabase](./ESTADO_GITHUB_ACTUAL.md) y el [plan maestro de tareas](./PLAN_DE_TRABAJO.md). El código fuente completo aún no se ha importado; no uses este repositorio como versión lista para producción.
- [Auditoría funcional de la fuente](./REVISION_FUNCIONAL_FUENTE.md): funciones presentes, límites confirmados y validaciones pendientes.
- [Decisión de alojamiento](./DECISION_ALOJAMIENTO.md): Netlify Free para el piloto y condiciones de Supabase Free, sin activar servicios ni cargos.
- [Guía de configuración de entorno](./CONFIGURACION_ENTORNO.md): variables seguras de Netlify y URLs de autenticación de Supabase.
- [Puertas de seguridad antes del lanzamiento](./GO_NO_GO_PRELANZAMIENTO.md): criterios obligatorios para no abrir pedidos antes de validar código, base de datos y permisos.
- [Estado y auditoría inicial de Supabase](./SUPABASE_ESTADO_Y_AUDITORIA.md): inventario real, advisors, cuaderno de consultas y puntos a revisar antes de migrar.
- [Auditoría general y continuación](./AUDITORIA_GENERAL_CONTINUACION_2026-11-28.md): resultados comprobados, límites técnicos y requisitos pendientes antes del lanzamiento.
- [Consultas de auditoría SQL posterior a migraciones](./supabase/POST_MIGRATION_SECURITY_AUDIT.sql): comprobaciones de solo lectura para RLS, permisos, funciones y Storage en un entorno aislado.
- [Endurecimiento de privacidad de sesión](./PRIVACIDAD_SESION_CAMBIO_CUENTA_2026-11-28.md): limpieza de datos privados al cambiar o cerrar sesión y límites de la verificación.
