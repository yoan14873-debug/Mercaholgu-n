# MERCAHOLGUÍN — PANEL DE TAREAS PENDIENTES

Última actualización: 2026-11-28

**Leyenda:** [ ] Pendiente · [~] En proceso · [x] Completado y verificado · [!] Requiere autorización/servicio externo.

Este archivo es la lista maestra del proyecto. Solo se marca [x] cuando la tarea se haya ejecutado y comprobado. No se consideran terminadas las tareas por estar solo diseñadas o documentadas.

## 1. Código y estructura del proyecto
- [~] Transferir el código fuente al repositorio: estructura Git preparada y app/layout.tsx transferido; faltan la página principal, estilos, librerías, scripts y demás archivos.
- [ ] Incorporar todas las migraciones y archivos necesarios.
- [ ] Instalar las dependencias.
- [ ] Generar y comprobar package-lock.json.
- [ ] Corregir errores de ESLint.
- [ ] Corregir errores de TypeScript.
- [ ] Ejecutar y superar la compilación de producción.
- [ ] Comprobar el funcionamiento desde Android.

## 2. Base de datos y seguridad
- [ ] Preparar y comprobar las 22 migraciones SQL en PostgreSQL/Supabase de prueba.
- [ ] Crear y verificar las tablas y relaciones.
- [ ] Configurar perfiles y roles: cliente, vendedor y administrador.
- [ ] Permitir cambiar de cliente a vendedor con la misma cuenta.
- [ ] Verificar las políticas RLS mediante pruebas con usuarios separados.
- [ ] Configurar y probar almacenamiento seguro de imágenes.
- [ ] Aislar pedidos y datos de cada vendedor.
- [ ] Comprobar recuperación de contraseñas.
- [ ] Comprobar sesiones y cierre de sesión.
- [ ] Implementar suspensión de cuentas y revocación de sesiones.
- [ ] Probar permisos de clientes, vendedores y administrador.

## 3. Funciones del marketplace
- [ ] Registro e inicio de sesión.
- [ ] Creación y administración de tiendas.
- [ ] Publicación, edición, ocultación y eliminación de productos.
- [ ] Clasificación automática por categorías.
- [ ] Carrito con productos de varias tiendas.
- [ ] Confirmación y separación de pedidos por tienda.
- [ ] Métodos de pago configurables por vendedor.
- [ ] Verificación manual de transferencias.
- [ ] Panel del vendedor y estadísticas.
- [ ] Panel administrativo privado.
- [ ] Moderación de tiendas, vendedores y productos.
- [ ] Productos destacados y anuncios.
- [ ] Asistente de ayuda de Mercaholguín conectado a funciones reales.

## 4. Mercaholguín a domicilio
- [ ] Solicitar productos que no estén publicados.
- [ ] Permitir adjuntar fotos o capturas de referencia.
- [ ] Recibir las solicitudes en el panel administrativo.
- [ ] Registrar búsqueda y confirmación del producto.
- [ ] Separar el costo del producto, la gestión y la entrega.
- [ ] Organizar recogida y entrega.
- [ ] Implementar y probar código de entrega de un solo uso.
- [ ] Comprobar la verificación del teléfono.

## 5. Funciones económicas y servicios adicionales
- [ ] Revisar soporte completo para CUP y USD.
- [ ] Implementar anticipos parciales si se necesitan.
- [ ] Resolver expiración automática de reservas de inventario.
- [ ] Preparar notificaciones externas.
- [ ] Evaluar verificación automática por SMS o WhatsApp.
- [ ] Incorporar estadísticas reales de visitas.
- [ ] Preparar solicitudes y aprobación de anuncios pagados.

**Límites de autorización:** no activar suscripciones, alquileres, comisiones, pagos reales ni servicios de pago sin autorización expresa. No contratar proveedores ni generar gastos sin autorización.

## 6. Pruebas generales
- [ ] Probar una cuenta de comprador.
- [ ] Probar dos vendedores independientes.
- [ ] Probar la cuenta administradora.
- [ ] Comprobar que un vendedor no pueda ver pedidos ajenos.
- [ ] Probar compras de varias tiendas.
- [ ] Probar transferencias y confirmaciones manuales.
- [ ] Probar solicitudes a domicilio.
- [ ] Probar códigos de entrega.
- [ ] Probar errores, permisos y sesiones.
- [ ] Corregir los problemas encontrados.

## 7. Puesta en marcha
- [ ] Elegir alojamiento gratuito o de bajo costo.
- [ ] Configurar las variables de entorno.
- [ ] Conectar la base de datos.
- [ ] Preparar el dominio, si procede.
- [ ] Comprobar la versión pública desde Android.
- [ ] Realizar una prueba piloto en Holguín.
- [ ] Preparar el marketplace para recibir usuarios y vendedores.

## Registro de comprobaciones ya realizadas
- [x] ZIP de código recibido y su integridad comprobada.
- [x] Comprobación estática de sintaxis TS/TSX y controles de seguridad del código: scripts locales superados.
- [x] Comprobación estructural léxica de las 22 migraciones: superada (no equivale a ejecutarlas en PostgreSQL).
- [x] Se creó en GitHub una base de proyecto y el archivo app/layout.tsx.
- [x] Se preparó y verificó el flujo de importación de la fuente; todavía no se ejecutó porque falta transferir el ZIP al repositorio.
- [x] Conexión GitHub comprobada con permisos efectivos de lectura y escritura en el repositorio de trabajo; se verificó la lectura de archivos y se registró el estado remoto en ESTADO_GITHUB_ACTUAL.md.
- [x] Proyecto Supabase comprobado en estado ACTIVE_HEALTHY; sin tablas ni migraciones, y sin cambios aplicados.
- [ ] Transferencia del resto de la fuente: pendiente.
- [ ] ESLint y build: pendientes; las dependencias no están instaladas.
- [ ] Instalación de dependencias: intentos npm offline y online no completados; el intento online agotó el tiempo de espera. No se generó package-lock.json.
- [ ] TypeScript completo: no pudo validarse; el compilador global reportó dependencias y tipos ausentes (Next, React, Supabase y tipos de Node), por lo que los errores derivados no se pueden separar todavía de los errores reales del proyecto.
- [ ] Proyecto Supabase de la aplicación: actualmente sin tablas ni migraciones aplicadas; no se modificó.

## Criterio de finalización
Mercaholguín no se considera terminado hasta que las funciones esenciales estén implementadas, la seguridad probada, la aplicación compile y las compras y solicitudes a domicilio funcionen correctamente.
