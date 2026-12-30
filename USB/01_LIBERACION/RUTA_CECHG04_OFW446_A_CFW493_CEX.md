# Ruta personalizada: CECHG04 · OFW 4.46 → Evilnat 4.93 CEX estándar

**Perfil de destino:** PS3 FAT CECHG04, placa NAND, retail CEX, OFW 4.46, sin modificaciones previas. Wi-Fi y Bluetooth funcionan. El mecanismo de carga Blu-ray no introduce discos. El usuario confirma que la placa lógica Blu-ray funciona; la avería conocida afecta al mecanismo de expulsión y al láser. Se elige CFW estándar.

**Estado del lector:** el usuario confirma que la placa lógica Blu-ray funciona. La avería descrita afecta al mecanismo de expulsión y al láser. Se conserva CEX estándar; esto no repara esos componentes, pero evita desactivar por firmware la electrónica que sí funciona.

## Decisión de firmware

- Firmware puente: **HFW 4.93.1**.
- Herramienta: **PS3Xploit Flash Writer 4.93**, publicación actualizada por Evilnat el 15-04-2026.
- Flash: **NAND** (CECHG04).
- CFW objetivo: **Evilnat 4.93 Cobra 8.5 CEX estándar**, sin overclock ni variantes NoBD/NoBT.
- No usar PEX/D-PEX/DEX salvo que la consola sea realmente una unidad de desarrollo; esta consola se trata como retail CEX.
- No instalar PS3HEN: el objetivo es CFW completo.

## Archivos que debe contener el USB

1. La carpeta `PS3/UPDATE/` con el HFW 4.93.1, solo durante la primera fase.
2. `05_HERRAMIENTAS_ADICIONALES/FLASH_WRITER_493/`: `index.html`, `flash493.P3T` y configuración MIME para autoalojar el Flash Writer.
3. `02_COPIAS_Y_DIAGNOSTICO/`: guía y herramientas de verificación.
4. El paquete PyPS3Checker para un ordenador que pueda analizar el dump.
5. Tras completar el parcheo, sustituir el PUP HFW por **Evilnat 4.93 CEX estándar** en `PS3/UPDATE/PS3UPDAT.PUP`.

El artefacto de preparación incorpora HFW 4.93.1 y Evilnat CEX estándar descargados durante la compilación, con MD5 contrastados. HFW: `D5B1F953972D0FBBBA5981181D5DD086`. Evilnat CEX estándar: `D3AF31CE6BDBC6790A5504CF8B3DA1B2` (archivo identificado como CEX estándar en Midnight Channel; el release del desarrollador enlaza la carpeta CEX).

## Secuencia de trabajo

### Fase 0 — comprobaciones antes de actualizar

- Confirmar en Ajustes → Ajustes del sistema → Información del sistema que sigue en **4.46**.
- Confirmar etiqueta CECHG04 y que la placa no haya sido sustituida.
- Desactivar actualización automática y no usar «Actualizar por Internet».
- Hacer copia de los datos importantes con la utilidad de copia de seguridad de PS3 si hay almacenamiento externo suficiente.
- Tener mando conectado por USB, alimentación estable y el USB FAT32 con tabla MBR.
- No iniciar si hay apagados espontáneos, sobrecalentamiento, errores de HDD o inestabilidad eléctrica.

### Fase 1 — instalar HFW 4.93.1

1. Descargar HFW 4.93.1 desde el enlace oficial publicado por PS3Xploit.
2. Verificar MD5 antes y después de copiarlo.
3. En el USB crear `PS3/UPDATE/PS3UPDAT.PUP`.
4. Conectar el USB al puerto derecho de la consola.
5. En XMB: Ajustes → Actualización del sistema → Actualizar mediante soporte de almacenamiento.
6. Confirmar que el archivo detectado es **HFW 4.93.1**, no OFW 4.93.
7. Dejar terminar el proceso sin apagar ni retirar el USB.

No se prescribe instalar HFW dos veces de forma automática: seguir la instrucción vigente del release/guía que se esté usando. No instalar OFW por delante ni usar actualización por Internet.

### Fase 2 — preparar y ejecutar Flash Writer 4.93

La publicación de Evilnat exige HFW 4.93.1. Recomienda alojar los archivos localmente. Las páginas GitHub pueden no negociar TLS compatible con el navegador antiguo de PS3; por eso el paquete incluye los dos archivos del escritor para autoalojamiento.

1. **Opción sin PC (Android):** copia la carpeta `FLASH_WRITER_493` al almacenamiento del teléfono, instala Termux desde F-Droid, ejecuta `pkg update && pkg install python iproute2`, entra en esa carpeta y ejecuta `python serve_flash_writer.py`. Averigua la IPv4 local con `ip -4 addr show` y usa esa dirección en el navegador de PS3. El servidor Python incluido sirve `.P3T` como binario y es de solo lectura. Mantén el teléfono y la PS3 en la misma Wi-Fi o conecta la PS3 al hotspot del teléfono. No expongas el servidor a redes públicas.
2. **Opción PC:** autoalojar la carpeta con Apache/XAMPP; `.htaccess` define el MIME de `.P3T`.
3. Abrir el navegador de PS3 y borrar cookies, caché, historial y datos de autenticación.
4. Abrir `http://IP_LOCAL_DEL_TELEFONO:8000/index.html` (o la dirección local del servidor PC) y cargar la página del Flash Writer.
5. Leer las comprobaciones en pantalla. Seleccionar **NAND**, nunca NOR.
6. Ejecutar las comprobaciones automáticas de versión mínima, firmware, HFW y hash del parche.
7. Si una comprobación falla, la herramienta aborta o el tipo de flash no coincide: detenerse. No buscar un parche alternativo ni forzar la operación.

### Fase 3 — dump NAND antes de escribir

1. Usar la opción de volcado de flash a USB.
2. Esperar al mensaje de finalización.
3. No ejecutar el parche todavía.
4. Copiar el dump a dos ubicaciones independientes fuera de la PS3.
5. Calcular SHA-256 de ambas copias y comprobar que coinciden.
6. Analizar el dump original con PyPS3Checker. Guardar el informe.
7. **No continuar** si aparecen peligros, avisos no explicados, tamaño incorrecto, copias distintas o errores de lectura. Una incidencia exclusiva que la guía de PyPS3Checker identifique expresamente como tolerable debe documentarse; no se debe asumir que cualquier warning es inocuo.

El dump contiene datos únicos de esta consola. No subirlo a GitHub, no compartirlo y no usar dumps de otra PS3.

### Fase 4 — parchear la flash

Solo si el dump es íntegro y PyPS3Checker da un resultado aceptable:

1. Volver a la página del Flash Writer.
2. Ejecutar «Patch flash memory» y confirmar que las comprobaciones siguen pasando.
3. No tocar el navegador, apagar, reiniciar ni desconectar la alimentación durante la escritura.
4. Esperar la confirmación del escritor.
5. En NAND con el flujo 4.93 puede aparecer Safe Mode en reinicios hasta reinstalar el firmware; está documentado para este método. No interpretar ese comportamiento como permiso para improvisar: continuar únicamente con el PUP preparado y la guía de instalación.

### Fase 5 — instalar Evilnat estándar

1. Obtener la variante **Evilnat 4.93 Cobra 8.5 CEX estándar**, no NoBD, no NoBT, no NoBD+NoBT y no OC, desde la publicación del desarrollador.
2. Comprobar el nombre exacto de la variante y el hash disponible en la fuente. Si no se puede verificar la procedencia/hash, no instalar.
3. Preparar el USB como `PS3/UPDATE/PS3UPDAT.PUP`.
4. Tras el parcheo, instalar el CFW desde el procedimiento indicado por la guía actual; si la consola está en Safe Mode, usar **System Update** (opción de actualización), nunca Restore PS3 System ni Initialize.
5. No interrumpir la instalación.
6. Al reiniciar, comprobar en Información del sistema que aparece 4.93 y verificar que las funciones CFW/Cobra están activas.

No instalar el PUP CFW antes de que el Flash Writer confirme el parcheo y el dump posterior esté verificado. No usar el menú «Actualizar por Internet».

## Después del primer arranque

- Guardar el informe PyPS3Checker, el SHA-256 del dump original y la versión exacta del CFW en el registro privado.
- Instalar homebrew de uno en uno: primero webMAN MOD, después Apollo Save Tool y el gestor elegido (IRISMAN o ManaGunZ Mod), verificando compatibilidad con CFW 4.93.
- No instalar HEN.
- Mantener desactivadas las actualizaciones automáticas.
- No compartir el dump NAND ni claves/identificadores de la consola.

## Condiciones de parada absoluta

- El modelo no coincide con CECHG04 o la placa pudo ser sustituida.
- Flash Writer detecta NAND/NOR diferente, firmware incompatible o hash de parche incorrecto.
- Dump incompleto, diferente entre copias o con errores no explicados.
- La herramienta no muestra exactamente el flujo 4.93 documentado.
- No se dispone de una copia verificada de la NAND y de un plan de recuperación.
- No se ha conseguido el PUP CEX estándar correcto y verificado.

## Fuentes primarias y guías de contraste

- Evilnat — Flash Writer 4.93 (requisitos, comprobaciones y autoalojamiento): https://www.psx-place.com/threads/ps3xploit-flash-writer-4-93-hfw-req.49967/
- Evilnat — CFW 4.93 Cobra 8.5: https://www.psx-place.com/resources/4-93-evilnat-cobra-8-5.1479/
- ConsoleMods — instalación CFW NAND: https://consolemods.org/wiki/PS3:Installing_CFW
- Brewology — guía actualizada del Flash Writer 4.93: https://store.brewology.com/ps3/guides/cfw/
- HFW 4.93.1 release: https://www.psx-place.com/threads/hfw-4-93-1-hybrid-firmware-official-release.49792/

**Principio del Cartucho Dorado:** primero identificar, después respaldar, verificar y solo entonces escribir la flash.
