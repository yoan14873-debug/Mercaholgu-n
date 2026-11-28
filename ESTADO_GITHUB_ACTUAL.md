# Estado verificado de Mercaholguín

Última verificación: 28-11-2026.

## GitHub
- Repositorio de trabajo: https://github.com/yoan14873-debug/Mercaholgu-n
- Rama principal: main.
- Permisos efectivos de la conexión: lectura, escritura y administración.
- La conexión pudo leer el repositorio y sus archivos; la escritura de archivos ya había sido probada en esta rama.
- Existe el flujo .github/workflows/import-source.yml para importar imports/mercaholguin-source.zip.
- No hay ejecuciones del flujo todavía (0 ejecuciones consultadas).
- La fuente completa de la aplicación todavía NO está en este repositorio. En el árbol actual solo constan los archivos de base del proyecto y el layout.
- El ZIP fuente local permanece íntegro; no se debe marcar su transferencia como terminada hasta comprobar que app/page.tsx, app/globals.css, lib/, scripts/ y supabase/migrations/ estén en GitHub.

## Supabase
- Proyecto: vzqddfzwogggbcrqcbra.
- Estado: ACTIVE_HEALTHY; PostgreSQL 17.12.
- Tablas del esquema public: ninguna.
- Historial de migraciones: vacío.
- Asesores de seguridad, rendimiento y salud: sin avisos en esta consulta.
- No se aplicó ninguna migración ni se modificó la base de datos.

## Próximas condiciones de verificación
1. Transferir la fuente completa y comprobar el árbol remoto.
2. Instalar dependencias y generar package-lock.json en un entorno con acceso a npm.
3. Ejecutar ESLint, TypeScript y build de producción.
4. Probar las migraciones y RLS en un entorno aislado antes de tocar la base principal.
5. No activar pagos, comisiones, suscripciones ni proveedores externos sin autorización expresa.

Este documento registra hechos comprobados; no certifica que la aplicación esté lista para producción.
