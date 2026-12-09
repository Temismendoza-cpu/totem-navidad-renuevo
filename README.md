# Tótem Navidad Renuevo

Pantalla vertical con un código QR. Las personas lo escanean, se toman una foto en su celular y la foto aparece sola en el tótem dentro de una tarjeta de Navidad. En el celular también pueden guardar su tarjeta.

- Tótem (abrir en el TV): https://temismendoza-cpu.github.io/totem-navidad-renuevo/
- Página del celular (la abre el QR): https://temismendoza-cpu.github.io/totem-navidad-renuevo/subir.html

## Configurar una sola vez (gratis, ~5 minutos)

Las fotos se guardan en Supabase (plan gratis).

1. Entra a https://supabase.com, crea una cuenta y un proyecto nuevo (cualquier nombre, por ejemplo `totem-renuevo`).
2. En el proyecto abre **SQL Editor › New query**, pega el contenido de [`setup.sql`](setup.sql) y presiona **Run**.
3. Abre **Project Settings › API Keys** (o "Data API") y copia la **Project URL** y la clave **publishable** (o "anon public").
4. Pega ambas en [`config.js`](config.js) y guarda. Esa clave es pública; nunca pongas la clave "secret" o "service_role".

## Teclas en el tótem

F pantalla completa · G girar 90° · → o Espacio siguiente foto · B ocultar la foto que se ve (por si llega algo inapropiado) · R volver a mostrar las ocultas · X deja la pantalla vacía y muestra solo las fotos que lleguen desde ese momento; las anteriores siguen guardadas en Supabase.

Para borrar fotos definitivamente: Supabase › Storage › fotos.

## TV girado (Android TV / Fully Kiosk)

Agrega `?girar=` a la dirección del tótem para que abra ya girado, sin teclado:

- TV girado hacia la derecha (sentido del reloj): https://temismendoza-cpu.github.io/totem-navidad-renuevo/?girar=3
- TV girado hacia la izquierda: https://temismendoza-cpu.github.io/totem-navidad-renuevo/?girar=1

Si se ve de cabeza, usa el otro número.
