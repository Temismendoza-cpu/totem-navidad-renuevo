-- Pega esto en Supabase › SQL Editor › New query y presiona Run.
-- Crea una carpeta pública "fotos" (máx. 5 MB por foto, solo imágenes)
-- y permite que cualquiera suba y vea fotos, pero no borrar ni cambiar.
insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('fotos', 'fotos', true, 5242880, array['image/jpeg','image/png','image/webp'])
on conflict (id) do nothing;

create policy "totem subir fotos" on storage.objects
  for insert to anon with check (bucket_id = 'fotos');

create policy "totem ver fotos" on storage.objects
  for select to anon using (bucket_id = 'fotos');
