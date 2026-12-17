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

## Panel administrador (fotos o video)

Panel: https://temismendoza-cpu.github.io/totem-navidad-renuevo/admin.html

Entra con la contraseña del administrador y elige qué se proyecta: **Fotos navideñas** (el tótem con QR), **Fotos Convención** (mismo tótem con QR, con el diseño "Somos Hijos"; el celular arma la tarjeta con ese diseño y esas fotos se guardan aparte en la carpeta `convencion/`) o **Video**. Puedes subir uno o varios videos MP4 a la vez (hasta 50 MB cada uno); los nuevos se agregan a la **lista de reproducción**, que puedes ordenar con ↑ ↓ y proyectar con **Proyectar lista** (al terminar un video empieza el siguiente y vuelve al primero). También puedes proyectar un solo video en bucle (límite del plan gratis de Supabase), elegir cuál proyectar, borrar videos, y escoger "Ver completo" o "Llenar pantalla" y con o sin sonido. El tótem revisa el panel cada 4 segundos y cambia solo; el video se repite en bucle y respeta `?girar=`.

Configurar una sola vez: en Supabase › SQL Editor pega [`setup-panel.sql`](setup-panel.sql) y presiona **Run** (crea la tabla `totem_estado` y la carpeta `videos`). Necesita el usuario administrador del paso "Borrar todas las fotos".

## Teclas en el tótem

F pantalla completa · G girar 90° · → o Espacio siguiente foto · B ocultar la foto que se ve (por si llega algo inapropiado) · R volver a mostrar las ocultas · X (o tocar 3 veces seguidas el logo junto al QR) borra para siempre todas las fotos, pidiendo la contraseña del administrador.

Para borrar fotos definitivamente: Supabase › Storage › fotos.

## TV girado (Android TV / Fully Kiosk)

Agrega `?girar=` a la dirección del tótem para que abra ya girado, sin teclado:

- TV girado hacia la derecha (sentido del reloj): https://temismendoza-cpu.github.io/totem-navidad-renuevo/?girar=3
- TV girado hacia la izquierda: https://temismendoza-cpu.github.io/totem-navidad-renuevo/?girar=1

Si se ve de cabeza, usa el otro número.

## Borrar todas las fotos (administrador)

1. En Supabase › Authentication › Users › Add user › Create new user, crea el usuario `admin@totem-renuevo.com` con una contraseña tuya y marca "Auto Confirm User".
2. En SQL Editor ejecuta [`setup-borrar.sql`](setup-borrar.sql).

En el tótem, X (o 3 toques al logo) pide esa contraseña la primera vez y borra todo. Ese navegador queda con la sesión iniciada.
