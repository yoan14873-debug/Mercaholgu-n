# Decisión provisional de alojamiento de Mercaholguín

Fecha de revisión: 28-11-2026  
Objetivo: arrancar sin contratar servicios ni activar cargos automáticos.

## Decisión

**Frontend: Netlify Free ($0/mes) para el piloto inicial.**  
**Base de datos/Auth/Storage: Supabase Free solo para desarrollo y piloto limitado, no como garantía de producción.**

No se ha creado ninguna cuenta, conectado una tarjeta, desplegado el sitio ni activado cobro alguno.

## Por qué Netlify Free

- Precio publicado: $0/mes.
- Admite Next.js y renderizado del lado del servidor sin configuración específica adicional.
- Permite proyectos comerciales dentro del límite del plan gratuito.
- La documentación de precios indica un límite de 300 créditos mensuales y que el plan gratuito tiene límites estrictos; no permite recargar automáticamente ni generar cargos por superar el límite.
- Incluye dominio de Netlify y SSL para comenzar sin comprar un dominio propio.

Fuentes oficiales:
- https://www.netlify.com/pricing/
- https://www.netlify.com/solutions/web-applications/
- https://docs.netlify.com/manage/accounts-and-billing/billing/billing-for-credit-based-plans/credit-based-pricing-plans/

## Condiciones y riesgos de Supabase Free

El precio publicado es $0/mes, con 500 MB de base de datos, 1 GB de almacenamiento de archivos, 5 GB de transferencia de salida y 50.000 usuarios activos mensuales. Los proyectos gratuitos pueden pausarse después de una semana de inactividad y no incluyen copias de seguridad automáticas.

Por eso:
- Es adecuado para desarrollo y un piloto controlado, no para confiarle operaciones comerciales sin respaldo.
- Antes de guardar pedidos o datos reales de clientes de forma continua, hay que resolver copias de seguridad, disponibilidad y recuperación.
- No se debe usar la base actual vacía como producción hasta que las migraciones y pruebas de seguridad estén aprobadas.

Fuente oficial: https://supabase.com/pricing

## Por qué no seleccionar Vercel Hobby

Aunque cuesta $0, Vercel limita Hobby al uso personal/no comercial. Mercaholguín pretende facilitar actividad comercial, por lo que no es la opción adecuada para el servicio público. El plan Pro publicado comienza en $20/mes.

Fuentes oficiales:
- https://vercel.com/pricing
- https://vercel.com/legal/terms

## Por qué no migrar ahora a Cloudflare Workers

Cloudflare Workers Free publica 100.000 solicitudes diarias, pero la ruta recomendada para Next.js actualmente es vinext, que sigue en beta. Migrar el proyecto Next.js 15 actual antes de compilar y probar la fuente añadiría otra variable técnica innecesaria. Se puede reevaluar cuando el código esté integrado y pase las pruebas.

Fuentes oficiales:
- https://developers.cloudflare.com/workers/framework-guides/web-apps/nextjs/
- https://developers.cloudflare.com/workers/platform/pricing/

## Próximos pasos sin gasto

1. Terminar transferencia e integración de la fuente en GitHub.
2. Compilar y probar el proyecto antes de conectarlo a Netlify.
3. Desplegar primero una vista de prueba privada/previsualización.
4. Configurar solo variables públicas de Supabase en el entorno de despliegue; nunca subir claves secretas al repositorio.
5. Mantener las operaciones reales desactivadas hasta probar Auth, RLS, Storage, pedidos y domicilio.
6. Confirmar que el uso mensual cabe en los 300 créditos de Netlify y que Supabase no se pausa por inactividad.

## Estado

La elección inicial de alojamiento queda documentada. No se ha desplegado ni publicado la aplicación. Cualquier cambio a un plan de pago, compra de dominio o activación de servicio con costo requiere autorización expresa.
