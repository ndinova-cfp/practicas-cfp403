-- Función para que el aviso automático de GitHub mantenga activo el proyecto.
-- Hace una lectura real y mínima de la tabla de intentos (devuelve solo cuántas filas
-- encontró hasta 1: no expone ningún dato). Una consulta que no toca tablas
-- (select 1) puede no contar como actividad y el proyecto se pausó igual.
create or replace function public.ping() returns int
language sql stable security definer set search_path = public as $$
  select count(*)::int from (select 1 from public.intentos limit 1) t
$$;
revoke all on function public.ping() from public;
grant execute on function public.ping() to anon, authenticated;
