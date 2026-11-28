# Estado técnico de Mercaholguín

**Fecha de revisión:** 28 de noviembre de 2026  
**Repositorio de trabajo:** `yoan14873-debug/Mercaholgu-n`  
**Estado:** preparación y validación; no apto todavía para operar con pedidos o pagos reales.

## Base de código revisada

Se recuperó y revisó el paquete `Mercaholguin-actualizado-integracion-27-11-2026.zip`. La copia de trabajo contiene una aplicación Next.js 15 / React 19 / TypeScript, 22 migraciones SQL de Supabase, documentación, scripts de comprobación estática y configuración de CI.

La revisión local registró:
- `scripts/check-static.mjs`: correcto.
- `scripts/check-sql-structure.mjs`: correcto en comprobaciones estructurales y de balance; no equivale a ejecutar SQL en PostgreSQL.
- Instalación npm sin red: no completada por dependencia no disponible en caché (`ENOTCACHED`).
- No se pudieron completar ESLint, TypeScript integral, compilación Next.js ni pruebas end-to-end.
- No se aplicaron migraciones a Supabase.

## Funciones presentes en la base revisada

La aplicación contiene interfaz de marketplace, autenticación Supabase, flujo de tiendas/productos/pedidos, paneles administrativos, controles de pago manual, solicitudes de domicilio y controles de códigos de entrega. Las migraciones incluyen esquema base, políticas de almacenamiento/RLS, flujos de entrega y checkout, moderación, destacados manuales y protecciones adicionales.

La presencia de código o migraciones no significa que esas funciones estén desplegadas o verificadas en el proyecto Supabase.

## Pendientes antes de cualquier lanzamiento

1. Incorporar y verificar todos los archivos fuente en este repositorio.
2. Instalar dependencias desde npm y generar un lockfile reproducible.
3. Ejecutar lint, comprobación TypeScript y build de producción.
4. Probar las 22 migraciones en una base de desarrollo antes de aplicarlas a la base principal.
5. Probar RLS y Storage con cuentas separadas de cliente, vendedor y administrador.
6. Completar expiración automática de reservas de inventario.
7. No tratar anticipos parciales como función disponible: no están implementados.
8. Resolver soporte integral de USD; el esquema revisado está centrado en CUP.
9. Configurar y autorizar un proveedor OTP antes de ofrecer verificación SMS.
10. Completar suspensión de cuentas Auth y revocación de sesiones.
11. Implementar notificaciones externas; la base revisada dispone de cola interna, no de entrega externa activa.
12. Sustituir el asistente de demostración por una integración real solo cuando se defina y autorice.
13. No activar suscripciones, comisiones, publicidad pagada ni pagos reales sin autorización expresa.

## Supabase observado

En la inspección anterior, el proyecto Supabase estaba activo, pero el esquema público no tenía tablas de la aplicación, no había migraciones registradas, usuarios Auth ni buckets de Storage. No se aplicaron cambios.

## Seguridad

- No incluir secretos, claves privadas ni archivos `.env.local` en el repositorio.
- La clave `service_role` nunca debe llegar al cliente.
- No habilitar compras reales antes de completar pruebas de permisos, pagos, pedidos y almacenamiento.
- Mantener las operaciones de administración restringidas al rol administrador y validadas en servidor/base de datos.

Este documento registra el estado observado; no declara completadas las tareas pendientes.
