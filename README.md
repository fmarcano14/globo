# 🌐 Globo

[Guía en español](#español)

Switch Mac keyboard layouts as soon as you **press** Fn / 🌐. Globo calls the macOS input source API directly, so you can keep typing without waiting for the Globe menu.

For example, switch from U.S. to Latin American and type `á` right away. Press 🌐 again to switch back.

**Trade-off** — Fn + Arrow and other Fn shortcuts also change the layout. Globo acts on key-down, before it knows whether you intend a shortcut.

## Install

You'll need a Mac with a physical Fn / Globe key, at least two enabled keyboard layouts, and Xcode Command Line Tools. Run `xcode-select --install` if you need the tools and wait for installation to finish. The original setup was tested on Apple silicon with U.S. and Latin American layouts. IMEs and emoji pickers are skipped.

1. In **System Settings → Keyboard**, remember your current **Press 🌐 key to** setting and choose **Do Nothing**. This prevents a double switch. Leave your keyboard layouts enabled.
2. In Terminal, run the following as your normal user.

   ```sh
   git clone https://github.com/fmarcano14/globo.git
   cd globo
   ./globo install
   ```

3. If prompted, enable **Globo** in **System Settings → Privacy & Security → Input Monitoring**. Then run `./globo restart` from the cloned folder.
4. Tap 🌐 once and check the input menu in the menu bar. With three or more layouts, Globo cycles through them in the order macOS returns.

Globo runs at login without a Dock icon. If the key seems stuck, check `./globo status`, verify the permission and restart Globo. If the native menu still appears, check the Globe setting and sign out and back in. The small indicator next to the text cursor is a separate macOS feature.

## Privacy and removal

Globo listens only for modifier changes and filters for Fn. It never polls the keyboard. If macOS cannot create the listener, Globo exits. Check Input Monitoring and run `./globo restart` to try again. It never records typed text or sends data over the network. The installer builds locally and creates two items under your account.

- `~/Library/Application Support/GloboDirecto/Globo`
- `~/Library/LaunchAgents/local.globodirecto.plist`

To remove it, run `./globo uninstall` from the cloned folder. Restore your previous Globe action in Keyboard settings and remove Globo from Input Monitoring if listed. You can then delete the cloned folder.

---

## Español

Globo cambia la distribución del teclado **al presionar Fn / 🌐**. Puedes pasar de EE. UU. a Latinoamérica y escribir una tilde enseguida, sin esperar a que desaparezca el selector de idiomas.

**Ten en cuenta** que Fn + flecha y otros atajos con Fn también cambiarán el idioma. El cambio ocurre antes de que pulses la segunda tecla.

### Instalación

Necesitas una Mac con tecla Fn / 🌐, dos o más distribuciones de teclado activas y las herramientas de línea de comandos de Xcode. Si te faltan, ejecuta `xcode-select --install` y espera a que termine la instalación. La configuración original se probó en Apple silicon con EE. UU. y Latinoamérica. Globo omite los métodos de entrada complejos (IME) y el selector de emojis.

1. En **Configuración del Sistema → Teclado**, anota la acción actual de 🌐 y selecciona **No hacer nada** para evitar que el idioma cambie dos veces. Mantén activas las distribuciones de teclado.
2. Abre Terminal y ejecuta estos comandos con tu usuario habitual.

   ```sh
   git clone https://github.com/fmarcano14/globo.git
   cd globo
   ./globo install
   ```

3. Si macOS solicita permiso, activa **Globo** en **Privacidad y seguridad → Monitoreo de entrada**. Después ejecuta `./globo restart` desde la carpeta que descargaste.
4. Toca 🌐 una vez y comprueba el idioma en la barra de menús. Si tienes tres o más distribuciones, Globo las recorre en el orden que devuelve macOS.

Globo arranca al iniciar sesión y no aparece en el Dock. Si no cambia el idioma, comprueba el estado con `./globo status`, revisa el permiso y reinicia Globo. Si sigue apareciendo el selector, revisa la acción de 🌐 y vuelve a iniciar sesión. La burbuja junto al cursor es una función aparte de macOS.

### Privacidad y desinstalación

Globo escucha cambios de teclas modificadoras y filtra los de Fn. No consulta el teclado periódicamente. Si macOS impide activar la escucha, Globo se cierra. Revisa el permiso de Monitoreo de entrada y ejecuta `./globo restart` para volver a intentarlo. No registra lo que escribes ni envía datos por internet. El instalador compila el programa en tu Mac y crea los dos archivos indicados [arriba](#privacy-and-removal).

Para quitarlo, ejecuta `./globo uninstall` desde la carpeta descargada. Restaura la acción anterior de 🌐 en Teclado y elimina Globo de Monitoreo de entrada si aparece en la lista. Después puedes borrar la carpeta descargada.
