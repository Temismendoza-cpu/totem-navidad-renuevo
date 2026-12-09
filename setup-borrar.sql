-- Permite que SOLO el usuario administrador del tótem borre fotos.
-- El correo debe ser igual a adminEmail en config.js.
create policy "totem admin ver fotos" on storage.objects
  for select to authenticated using (bucket_id = 'fotos');

create policy "totem admin borrar fotos" on storage.objects
  for delete to authenticated
  using (bucket_id = 'fotos' and (auth.jwt() ->> 'email') = 'admin@totem-renuevo.com');
