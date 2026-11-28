# Endurecimiento de privacidad de sesión — 28-11-2026

Se amplió la limpieza de datos privados de la interfaz al cambiar de cuenta y al cerrar sesión.

La limpieza ahora incluye:
- Pedidos, subpedidos y códigos de entrega en memoria.
- Bandejas administrativas de usuarios, tiendas, productos, pedidos, pagos y solicitudes a domicilio.
- Datos de tienda/vendedor, pedidos y notificaciones del vendedor.
- Formularios no enviados de tienda, producto, checkout y solicitud a domicilio.
- Selección de tienda, vista/pestaña del panel y periodo estadístico.
- Datos de demostración de productos del vendedor y conversación temporal del asistente.
- Clave de idempotencia y bandera de envío del checkout en memoria.

El cierre de sesión invoca explícitamente la misma limpieza después de que Supabase confirma que la operación no devolvió error.

## Verificación
En la copia local integrada:
- `node scripts/check-static.mjs`: correcto.
- `node scripts/check-sql-structure.mjs`: correcto para las 22 migraciones.
- El ZIP actualizado supera `unzip -t`.

No se ejecutó build, ESLint, SQL real ni una prueba manual de dos cuentas en el mismo navegador. Esta corrección todavía debe integrarse al código remoto junto con el resto de la fuente, porque no se ha podido transferir el ZIP completo al repositorio mediante el conector disponible.

## Límite
La limpieza de estado visual no sustituye RLS ni revocación de sesiones en servidor. No se debe considerar una prueba de aislamiento multiusuario completa hasta probarla con cuentas distintas y revisar la base de datos.
