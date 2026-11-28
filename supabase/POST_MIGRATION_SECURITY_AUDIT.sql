-- Mercaholguín: auditoría de solo lectura posterior a migraciones.
-- Ejecutar en SQL Editor después de aplicar migraciones SOLO en un entorno aislado.
-- No crea ni modifica objetos. Revisar resultados antes de abrir Data API.

-- 1) Tablas públicas: RLS habilitado y forzado.
select n.nspname as schema_name, c.relname as table_name,
       c.relrowsecurity as rls_enabled, c.relforcerowsecurity as rls_forced,
       pg_catalog.pg_get_userbyid(c.relowner) as owner
from pg_catalog.pg_class c
join pg_catalog.pg_namespace n on n.oid = c.relnamespace
where n.nspname = 'public' and c.relkind in ('r', 'p')
order by c.relname;

-- 2) Políticas: roles, operaciones y expresiones efectivas.
select schemaname, tablename, policyname, permissive, roles, cmd, qual, with_check
from pg_catalog.pg_policies
where schemaname in ('public', 'storage')
order by schemaname, tablename, policyname;

-- 3) Privilegios efectivos por tabla para anon/authenticated/service_role.
select table_schema, table_name, grantee, privilege_type
from information_schema.role_table_grants
where table_schema in ('public', 'storage')
  and grantee in ('anon', 'authenticated', 'service_role')
order by table_schema, table_name, grantee, privilege_type;

-- 4) Funciones SECURITY DEFINER y permisos EXECUTE.
select n.nspname as schema_name, p.proname as function_name,
       pg_catalog.pg_get_function_identity_arguments(p.oid) as arguments,
       pg_catalog.pg_get_userbyid(p.proowner) as owner, p.proconfig as function_settings,
       p.proacl as explicit_acl,
       pg_catalog.has_function_privilege('anon', p.oid, 'EXECUTE') as anon_can_execute,
       pg_catalog.has_function_privilege('authenticated', p.oid, 'EXECUTE') as authenticated_can_execute,
       pg_catalog.has_function_privilege('service_role', p.oid, 'EXECUTE') as service_role_can_execute
from pg_catalog.pg_proc p
join pg_catalog.pg_namespace n on n.oid = p.pronamespace
where n.nspname in ('public', 'private') and p.prosecdef
order by n.nspname, p.proname;

-- 5) Tablas privadas: confirmar que no están expuestas vía API pública.
select n.nspname as schema_name, c.relname as table_name, c.relrowsecurity as rls_enabled,
       has_table_privilege('anon', c.oid, 'SELECT') as anon_select,
       has_table_privilege('authenticated', c.oid, 'SELECT') as authenticated_select
from pg_catalog.pg_class c
join pg_catalog.pg_namespace n on n.oid = c.relnamespace
where n.nspname = 'private' and c.relkind in ('r', 'p')
order by c.relname;

-- 6) Buckets y políticas de Storage. Las políticas no crean buckets.
select id, name, public, file_size_limit, allowed_mime_types
from storage.buckets order by id;

select schemaname, tablename, policyname, roles, cmd, qual, with_check
from pg_catalog.pg_policies
where schemaname = 'storage'
order by tablename, policyname;

-- 7) Extensiones requeridas por funciones hash.
select e.extname, n.nspname as extension_schema, e.extversion
from pg_catalog.pg_extension e
join pg_catalog.pg_namespace n on n.oid = e.extnamespace
where e.extname in ('pgcrypto');

-- 8) Estado de migraciones registrado por Supabase.
select version, name from supabase_migrations.schema_migrations order by version;
