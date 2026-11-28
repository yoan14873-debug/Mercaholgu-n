# Configuración segura de variables de entorno

Guía preparada para el futuro despliegue de Mercaholguín en Netlify y Supabase. No contiene credenciales reales.

## Variables que necesita la aplicación

En Netlify, crear estas variables para el contexto de producción y para Deploy Previews cuando corresponda:

| Variable | Valor |
|---|---|
| `NEXT_PUBLIC_SUPABASE_URL` | URL HTTPS del proyecto Supabase |
| `NEXT_PUBLIC_SUPABASE_ANON_KEY` | Clave pública anon o publishable del proyecto |

La aplicación actual lee exactamente estos dos nombres en `lib/supabase/client.ts`. Las variables `NEXT_PUBLIC_*` se incluyen en el código cliente; por tanto, solo se debe usar la clave pública de Supabase protegida por RLS.

**Nunca** colocar `service_role`, claves secretas, contraseñas de base de datos, tokens personales o credenciales administrativas en variables `NEXT_PUBLIC_*`, archivos del repositorio o código del navegador.

## Dónde guardarlas en Netlify

1. Abrir el proyecto de sitio en Netlify.
2. Ir a **Project configuration → Environment variables**.
3. Añadir las dos variables anteriores.
4. Asegurar que el ámbito incluya **Builds**, porque Next.js las necesita al compilar.
5. Definir los valores para Production y, si se usarán, Deploy Previews.
6. Volver a compilar y desplegar después de guardar los valores.

Netlify no lee automáticamente archivos `.env` del repositorio durante el build. Las variables deben guardarse en el panel, CLI o API de Netlify. Para este proyecto se recomienda el panel y no subir un archivo con valores reales.

## Dónde obtener los valores públicos

En el panel del proyecto Supabase, abrir la sección de configuración de API del proyecto y copiar:
- Project URL.
- Publishable key (o la clave anon pública heredada, si es la que muestra el proyecto).

El proyecto actual todavía no tiene tablas ni migraciones aplicadas; no desplegar el sitio conectado a datos reales hasta que las pruebas de esquema, RLS y Storage pasen.

## URLs de Auth

Cuando exista una URL de Netlify:
1. En Supabase, abrir **Authentication → URL Configuration**.
2. Cambiar **Site URL** a la URL pública exacta del sitio.
3. Añadir las URLs locales necesarias para desarrollo: `http://localhost:3000/**`.
4. Añadir el patrón de Deploy Previews recomendado por Supabase para Netlify: `https://**--my_org.netlify.app/**`, sustituyendo `my_org` por el identificador real de la cuenta/equipo.
5. En producción, preferir la URL exacta del sitio y no un comodín general.

La Site URL es importante para los enlaces de confirmación y recuperación de contraseña. No habilitar proveedores sociales ni SMS hasta que se necesiten y se autorice su configuración/costo.

## Estado actual

- `.env.example` contiene solo marcadores, no secretos.
- No se ha creado `.env.local`.
- No se han añadido variables a Netlify porque todavía no existe un sitio de despliegue conectado y no se han suministrado valores del proyecto.
- No se ha cambiado la configuración de Auth en Supabase.
- La clave de servicio nunca debe llegar al navegador.

## Referencias oficiales

- Netlify: https://docs.netlify.com/build/environment-variables/
- Netlify: https://docs.netlify.com/build/environment-variables/get-started/
- Supabase: https://supabase.com/docs/guides/auth/redirect-urls
- Supabase: https://supabase.com/docs/guides/api/securing-your-api
