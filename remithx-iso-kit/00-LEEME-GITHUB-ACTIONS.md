# Construir la ISO real de REMITHX OS con GitHub Actions (sin usar tu propio PC)

Esta es la forma más fácil de conseguir el archivo `.iso` booteable real: en vez
de instalar VirtualBox + Ubuntu en tu computador, le pides a los servidores de
GitHub (gratis) que hagan la construcción por ti. Esos servidores sí tienen
internet real y suficiente memoria/disco, que es justo lo que yo no tengo aquí
para hacerlo por ti.

## Qué vas a necesitar

- Una cuenta de GitHub (gratis). Si no tienes, créala en github.com.
- El archivo que te envío, `remithx-iso-kit.zip`. Al extraerlo en tu
  computador (clic derecho → "Extraer todo") te van a quedar **dos carpetas
  sueltas, una al lado de la otra**: `.github` y `remithx-iso-kit`. Las dos
  tienen que subirse juntas, como carpetas independientes — ninguna va
  metida dentro de la otra. La carpeta `.github` es la que le dice a GitHub
  qué construir; `remithx-iso-kit` trae la interfaz y los scripts.

## Paso a paso

1. **Crea el repositorio** (si ya lo hiciste, pasa al punto 2). En github.com,
   dale al botón verde "New" (o el "+" arriba a la derecha → "New
   repository"). Ponle un nombre, por ejemplo `remithx-os`. Déjalo como
   **Público** (esto es importante: en un repositorio público, GitHub te deja
   usar sus máquinas de construcción gratis y sin límite de tiempo; en uno
   privado solo te regalan una cuota limitada al mes). No necesitas marcar
   ninguna otra casilla. Dale "Create repository".

2. **Sube las dos carpetas.** En la página del repositorio (la que ya tienes
   abierta, con el cuadro azul "Configuración rápida"), haz clic en el enlace
   **"sube uno existente"**. Eso te lleva a una página con un recuadro
   grande para soltar archivos. Ahí, desde el explorador de archivos de
   Windows, selecciona **las dos carpetas a la vez** (`.github` y
   `remithx-iso-kit`, extraídas del zip) y arrástralas juntas dentro del
   recuadro. Espera a que termine de subir — el archivo de la interfaz pesa
   bastante, así que puede tardar un par de minutos. Cuando termine, baja
   hasta el final de la página y dale al botón verde **"Commit changes"**
   (o "Confirmar cambios").

   Verifica después de subir que en la página principal del repositorio
   aparezcan, al mismo nivel, una carpeta `.github` y una carpeta
   `remithx-iso-kit` — si en cambio ves una sola carpeta que contiene a la
   otra adentro, el workflow no va a funcionar y toca subirlo de nuevo
   arrastrando las dos por separado.

3. **Activa las Actions.** Ve a la pestaña **Actions** en la parte de arriba
   del repositorio. Si te sale un aviso preguntando si quieres habilitar los
   workflows, acéptalo.

4. **Ejecuta la construcción.** En la lista de la izquierda vas a ver
   "Construir ISO de REMITHX OS". Dale clic, y luego al botón **Run workflow**
   (puede estar escondido en un desplegable a la derecha) → confirma con el
   segundo botón **Run workflow** que aparece.

5. **Espera.** La construcción completa puede tardar entre 40 y 90 minutos
   (está descargando e instalando un sistema Ubuntu completo con Waydroid y
   Wine, no es poca cosa). Puedes cerrar la página y volver después; el
   progreso queda guardado. Si quieres ver cómo va, entra de nuevo a la
   pestaña Actions y haz clic en la ejecución que está corriendo.

6. **Descarga la ISO.** Cuando la ejecución termine con una palomita verde,
   entra a esa ejecución y baja hasta el final de la página, a la sección
   **Artifacts**. Ahí vas a ver `REMITHX-OS-iso` — descárgalo. Te va a llegar
   como un `.zip`; ábrelo y adentro está el archivo `REMITHX-OS.iso`, listo
   para grabar.

7. **Graba la ISO en una USB.** Con Rufus (Windows) o Balena Etcher, igual que
   ya te expliqué antes: seleccionas la ISO, seleccionas la memoria USB, y le
   das grabar.

8. **Instala/arranca con esa USB** en el computador donde quieras probar
   REMITHX OS, tal como se explica en `00-LEEME.md`.

## Algo importante que debes saber

Esta es la primera vez que esta construcción corre de principio a fin — yo no
tengo forma de probarla en este entorno porque aquí no tengo acceso real a
internet para descargar Ubuntu, Waydroid ni Wine. Es un script real y
cuidadosamente armado, pero si la ejecución falla en algún paso, no te
preocupes: entra a la ejecución fallida, abre el paso que salió en rojo, copia
el texto del error (o mándame una captura) y lo arreglamos juntos, sin que
tengas que tocar nada técnico tú mismo.

Waydroid no se "enciende" durante la construcción de la ISO — eso tardaría
demasiado y necesita cosas que solo existen en una máquina real encendida. En
vez de eso, queda programado para inicializarse solo, una única vez, la
primera vez que la máquina final arranque con el sistema ya instalado.
