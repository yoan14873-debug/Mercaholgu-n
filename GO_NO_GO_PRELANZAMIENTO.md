# Mercaholguín — Puertas de seguridad antes del lanzamiento

Última revisión: 2026-11-27

## Decisión actual

**NO-GO para abrir compras, recibir pedidos reales o almacenar datos operativos de clientes.**
**GO limitado para continuar desarrollo, integración y pruebas sin datos reales.**

La interfaz y las migraciones existen en una copia ZIP revisada, pero el código completo aún no está integrado en el repositorio y el proyecto Supabase conectado sigue sin tablas ni migraciones aplicadas.

## Puertas obligatorias

| Puerta | Evidencia exigida | Estado |
|---|---|---|
| Fuente integrada | Página principal, estilos, librerías, scripts y 22 migraciones en GitHub; comparación con el ZIP y hash registrados | BLOQUEADA |
| Dependencias reproducibles | Instalación limpia y lockfile versionado | PENDIENTE |
| Calidad de código | ESLint, TypeScript y build de producción sin errores | PENDIENTE |
| Base de datos | Las 22 migraciones aplicadas y probadas primero en PostgreSQL/Supabase aislado | PENDIENTE |
| Autorización | Pruebas RLS con cliente, dos vendedores y administrador; intentos cruzados denegados | PENDIENTE |
| Archivos | Storage privado/público según diseño, límites de tamaño/tipo y permisos probados | PENDIENTE |
| Pedidos | Carrito multi-tienda, separación por vendedor, estados e integridad histórica probados | PENDIENTE |
| Pagos | Solo métodos informativos y verificación manual; ninguna confirmación automática por captura | PENDIENTE |
| Sesiones | Recuperación de contraseña, cierre de sesión, suspensión y revocación probados | PENDIENTE |
| Móvil | Flujo completo probado en Android real y conexiones lentas | PENDIENTE |
| Operación | Copias de seguridad, recuperación, monitoreo y responsable de incidencias definidos | PENDIENTE |
| Piloto | Prueba controlada con usuarios que acepten participar, sin cobros automáticos | PENDIENTE |

## Reglas que no se deben saltar

1. No aplicar migraciones a la base principal mientras no exista un entorno de prueba aislado y un resultado satisfactorio.
2. No publicar credenciales privadas ni usar la clave `service_role` en el navegador.
3. No habilitar compras reales mientras RLS, pedidos, sesiones y almacenamiento no estén probados.
4. No marcar una función como terminada porque exista un botón, una pantalla o una migración: debe pasar una prueba funcional.
5. No aceptar un comprobante como prueba definitiva de que una transferencia fue recibida.
6. No activar comisiones, alquileres, suscripciones, anuncios pagados, pagos integrados ni servicios externos de pago sin autorización expresa.
7. No usar datos personales reales durante las pruebas iniciales; emplear cuentas y datos ficticios.

## Limitaciones funcionales ya identificadas

- La base revisada está centrada en CUP; el soporte integral de USD no está demostrado.
- La cola de notificaciones no significa que exista envío real por correo, SMS o WhatsApp.
- La verificación SMS/WhatsApp requiere proveedor y configuración que aún no están autorizados.
- El asistente visible es una demostración, no una IA conectada a inventario o pedidos.
- Los anticipos parciales y la expiración automática de reservas no están implementados.
- La suspensión de tienda no demuestra todavía suspensión completa de Auth ni revocación de sesiones.

## Criterio para pasar a piloto

Todas las puertas críticas (fuente, instalación, build, migraciones aisladas, RLS, Storage, pedidos y sesiones) deben estar aprobadas. El piloto debe empezar con operaciones supervisadas, pagos fuera de la plataforma y un mecanismo manual de soporte y recuperación.

Este documento es un control de lanzamiento, no una declaración de que las pruebas estén realizadas.
