-- Panel administrador del tótem. Pega esto en Supabase › SQL Editor › New query y presiona Run.
-- 1) Una tabla con UNA fila que dice qué se proyecta (fotos o video).
-- 2) Una carpeta pública "videos" (máx. 50 MB por video, el límite del plan gratis).
-- Solo el administrador (admin@totem-renuevo.com) puede cambiar el estado y subir o borrar videos.

create table if not exists public.totem_estado (
  id int primary key default 1 check (id = 1),
  modo text not null default 'fotos' check (modo in ('fotos', 'convencion', 'video')),
  video text,
  ajuste text not null default 'contain' check (ajuste in ('contain', 'cover')),
  sonido boolean not null default false,
  actualizado timestamptz not null default now()
);
insert into public.totem_estado (id) values (1) on conflict (id) do nothing;

alter table public.totem_estado enable row level security;
grant select on public.totem_estado to anon, authenticated;
grant update on public.totem_estado to authenticated;

drop policy if exists "totem leer estado" on public.totem_estado;
create policy "totem leer estado" on public.totem_estado
  for select to anon, authenticated using (true);

drop policy if exists "totem admin cambiar estado" on public.totem_estado;
create policy "totem admin cambiar estado" on public.totem_estado
  for update to authenticated
  using ((auth.jwt() ->> 'email') = 'admin@totem-renuevo.com')
  with check ((auth.jwt() ->> 'email') = 'admin@totem-renuevo.com');

insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('videos', 'videos', true, 52428800, array['video/mp4', 'video/webm', 'video/quicktime'])
on conflict (id) do nothing;

drop policy if exists "totem admin ver videos" on storage.objects;
create policy "totem admin ver videos" on storage.objects
  for select to authenticated
  using (bucket_id = 'videos' and (auth.jwt() ->> 'email') = 'admin@totem-renuevo.com');

drop policy if exists "totem admin subir videos" on storage.objects;
create policy "totem admin subir videos" on storage.objects
  for insert to authenticated
  with check (bucket_id = 'videos' and (auth.jwt() ->> 'email') = 'admin@totem-renuevo.com');

drop policy if exists "totem admin borrar videos" on storage.objects;
create policy "totem admin borrar videos" on storage.objects
  for delete to authenticated
  using (bucket_id = 'videos' and (auth.jwt() ->> 'email') = 'admin@totem-renuevo.com');

-- Modo "convencion" (diseño Somos Hijos) para tablas creadas antes de agregarlo.
alter table public.totem_estado drop constraint if exists totem_estado_modo_check;
alter table public.totem_estado add constraint totem_estado_modo_check check (modo in ('fotos', 'convencion', 'video'));

-- Lista de reproducción: varios videos en orden, uno tras otro.
alter table public.totem_estado add column if not exists lista text[] not null default '{}';
alter table public.totem_estado add column if not exists secuencia boolean not null default false;
