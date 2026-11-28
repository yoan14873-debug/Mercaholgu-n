# Auditoría funcional del ZIP fuente de Mercaholguín

Fecha de revisión: 28-11-2026  
Fuente revisada localmente: `Mercaholguin-actualizado-integracion-27-11-2026.zip`  
SHA-256: `afb6041dee8d7538e0d69464a244801b6a4848691a481b5629b57cf5a377c197`

## Alcance y criterio

Esta revisión inspecciona el código fuente local, las 22 migraciones SQL y los criterios de prueba. No significa que la fuente esté incorporada en GitHub, que las migraciones estén desplegadas o que las funciones hayan superado pruebas reales.

## Funciones que sí aparecen implementadas en el código fuente

- Autenticación por correo y contraseña con Supabase Auth.
- Recuperación de contraseña mediante el enlace estándar de Supabase.
- Solicitud y confirmación de verificación telefónica OTP, condicionada a que se configure un proveedor en Supabase.
- Perfil inicial de cliente y rol de vendedor adicional al crear una tienda, conservando la cuenta original.
- Catálogo conectado a Supabase, páginas de tiendas, publicaciones y categorías dinámicas.
- Carrito que vuelve a sincronizar los datos del catálogo antes del checkout.
- Checkout transaccional en RPC, con pedido principal y subpedidos por tienda.
- Métodos de pago por tienda: efectivo, transferencia y Zelle; el checkout comprueba compatibilidad.
- Envío de comprobantes y confirmación/rechazo administrativo; la interfaz informa que el comprobante no equivale a dinero recibido.
- Panel vendedor, productos, pedidos propios, preferencias de notificación y métricas por período.
- Funciones administrativas para consultar usuarios, tiendas, productos y pedidos, moderar publicaciones y suspender tiendas.
- Solicitudes a domicilio con foto de referencia, cotización separada de producto/gestión/entrega, aceptación y código de entrega.
- Código de entrega de un solo uso con hash SHA-256, límite de intentos y bloqueo temporal, según las migraciones recientes.
- Protección de checkout frente a reintentos mediante clave idempotente.
- RLS y privilegios explícitos declarados para las tablas principales y RPC usados por el frontend.

## Limitaciones confirmadas en la fuente

1. El catálogo conserva datos de demostración cuando Supabase no está configurado; no deben confundirse con inventario real.
2. La interfaz tiene rutas de demostración local para pedidos y publicaciones si no hay conexión Supabase.
3. La moneda del esquema está restringida a CUP. USD no está implementado de extremo a extremo.
4. Los avisos externos por correo, WhatsApp o SMS se guardan como preferencias/cola; el código no demuestra envío efectivo por un proveedor.
5. La verificación telefónica depende de configurar y financiar un proveedor compatible en Supabase. No se ha configurado ninguno.
6. El asistente de la interfaz se declara demostrativo y no está conectado a IA ni a inventario en tiempo real.
7. No se encontró implementación completa de anticipos parciales.
8. La expiración automática de reservas de inventario no está resuelta como tarea operativa probada.
9. La suspensión de tiendas y bloqueo de escritura existen; la suspensión integral de cuentas Auth y revocación de sesiones no está implementada.
10. No se han activado alquileres, comisiones, suscripciones ni pagos reales; deben permanecer desactivados sin autorización expresa.

## Actualización de accesibilidad móvil (ZIP revisado del 28-11-2026)

Se añadieron enlace para saltar al catálogo, atributos ARIA al menú móvil, foco visible, soporte para movimiento reducido y ajustes de modales/toasts en pantallas pequeñas. El script de comprobación estática ahora comprueba estos requisitos. Las modificaciones están en el ZIP local revisado, todavía no en el árbol remoto.

Nuevo ZIP revisado: `Mercaholguin-fuente-revisada-28-11-2026.zip`  
SHA-256: `b92aa8538e5699fe265228166c6ba7287df362dfdf2be652d59d84c1f170d722`

## Validaciones realizadas

- ZIP íntegro; SHA-256 coincide con el artefacto registrado.
- Los archivos principales requeridos por el importador existen en la raíz del ZIP.
- El ZIP contiene exactamente 22 migraciones numeradas.
- El archivo ZIP no contiene rutas absolutas ni segmentos de recorrido `..` detectados por la comprobación de seguridad previa a extracción.
- `scripts/check-static.mjs`: superado anteriormente.
- `scripts/check-sql-structure.mjs`: superado anteriormente.

## Pendiente antes de considerar funcionalidad terminada

- Incorporar este código al repositorio remoto y comprobar el árbol.
- Instalar dependencias y generar lockfile.
- Ejecutar ESLint, TypeScript y build con dependencias instaladas.
- Ejecutar las 22 migraciones en una base PostgreSQL de prueba y validar RLS/Storage con cuentas aisladas.
- Completar las pruebas funcionales documentadas en `supabase/TEST_PLAN.md`.
- No realizar pedidos reales ni abrir registro público antes de pasar estas pruebas.

## Decisión de seguridad

La fuente se considera un prototipo funcional conectado parcialmente, no una plataforma lista para producción. La base de datos principal permanece sin cambios y no se han usado claves de servicio en el navegador.
