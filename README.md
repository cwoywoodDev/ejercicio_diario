# Ejercicio diario

App web (HTML, CSS y JavaScript, sin compilar) para registrar el ejercicio de cada día,
ver el resumen semanal y recibir recomendaciones. Los datos se guardan en **Supabase**
(PostgreSQL) y cada persona entra con un enlace a su email. Sin conexión o sin sesión,
la app sigue funcionando y guarda en el navegador.

| Archivo | Para qué sirve |
|---|---|
| `index.html` | La app completa |
| `config.js` | URL y clave pública de tu proyecto de Supabase |
| `schema.sql` | Tablas (sesiones, perfiles, hidratación) y reglas de seguridad |
| `manifest.webmanifest`, `icono-192.png`, `icono-512.png` | Permiten instalarla como app en el móvil |
| `sw.js` | Hace que abra sin conexión |

## 1. Crear la base de datos (Supabase, plan gratuito)

1. Crea una cuenta y un proyecto en https://supabase.com.
2. Ve a **SQL Editor → New query**, pega el contenido de `schema.sql` y pulsa **Run**.
3. Ve a **Project Settings → API** y copia la **Project URL** y la clave **anon / publishable**
   en `config.js`. No uses nunca la clave `service_role` / `secret`.

## 2. Publicar en GitHub Pages

1. Crea un repositorio nuevo en GitHub (por ejemplo `ejercicio-diario`).
2. Sube **todos** los archivos de esta carpeta (botón **Add file → Upload files**, o con git).
3. En el repositorio: **Settings → Pages → Build and deployment → Source: Deploy from a branch**,
   rama `main`, carpeta `/ (root)` y **Save**.
4. En un minuto tendrás la app en `https://TU-USUARIO.github.io/ejercicio-diario/`.

Con git:

```bash
git init
git add .
git commit -m "Ejercicio diario"
git branch -M main
git remote add origin https://github.com/TU-USUARIO/ejercicio-diario.git
git push -u origin main
```

## 3. Permitir el inicio de sesión desde tu web

En Supabase, **Authentication → URL Configuration**:

- **Site URL**: `https://TU-USUARIO.github.io/ejercicio-diario/`
- **Redirect URLs**: añade la misma dirección.

Sin esto, el enlace del email te llevará a otra dirección.

## 4. Usarla a diario en el móvil

Abre la dirección de GitHub Pages en el móvil, entra con tu email y:

- **Android (Chrome):** menú ⋮ → **Instalar aplicación** (o **Añadir a pantalla de inicio**).
- **iPhone (Safari):** botón Compartir → **Añadir a pantalla de inicio**.

Se abrirá a pantalla completa como cualquier app. Sin conexión abre igualmente y guarda en el
teléfono; lo que registres sin conexión se queda en ese dispositivo hasta que vuelvas a guardar
o editar con conexión.

Truco: en el iPhone, el enlace del email ábrelo en Safari antes de instalarla, o vuelve a entrar
desde la app instalada, porque cada una guarda su propia sesión.

## Cómo se usa

- **Registrar:** elige tipo (con **Otro** puedes escribir el nombre), minutos e intensidad y guarda.
- **Cronómetro:** elige tipo e intensidad, pulsa **Iniciar**; puedes pausar; **Finalizar y guardar**
  crea la sesión con el tiempo exacto. Sigue contando aunque cierres la app.
- **Música:** pega el enlace de un vídeo o una lista de YouTube y pulsa **Reproducir**. Ponle un
  nombre y pulsa **Guardar en favoritas** para tenerla a mano (las favoritas se guardan en ese
  navegador). Sigue sonando mientras usas el resto de la app; con la pantalla bloqueada el móvil
  puede pausarla.
- **Hidratación:** pulsa **+ Vaso** o **+ Botella** cada vez que bebas; el vaso se llena con una
  animación. La meta del día suma automáticamente agua extra según el ejercicio registrado.
- **Recuperación:** al terminar una sesión aparece qué beber (agua o electrolitos, y cuánto) y qué
  comer (por ejemplo, un snack con proteína o un batido de plátano y proteína) según el tipo de
  ejercicio, los minutos y la intensidad.
- **Meta semanal:** cámbiala en la cabecera; se guarda en tu cuenta.
- **Recomendaciones:** se calculan con tus registros (descanso, fuerza, minutos que faltan, variedad).

## Actualizar la app

Cambia los archivos en GitHub. Si no ves los cambios en el móvil, sube el valor de `VERSION`
en `sw.js` (por ejemplo de `ejercicio-v2` a `ejercicio-v3`) y vuelve a abrir la app dos veces.

## Notas

- La clave `anon` queda visible en el código: es normal. Lo que protege los datos son las
  reglas RLS de `schema.sql`, que solo dejan a cada persona leer y cambiar sus filas.
- El plan gratuito de Supabase limita los emails de inicio de sesión por hora; para más uso,
  configura tu propio servidor SMTP en **Authentication → Emails**.
- Las sesiones que ya tuvieras en el navegador se suben a tu cuenta la primera vez que entras.
- Las recomendaciones son generales y no sustituyen el consejo de un médico o entrenador.
