# RUTA B — Firmware superior a 3.55

Esta ruta es para una CECHG04 cuyo **Software del sistema actual** sea superior a 3.55.

## Qué significa

En una FAT compatible, estar por encima de 3.55 no elimina automáticamente la posibilidad de CFW. Antes hay que habilitar la instalación de CFW mediante un método de parcheo de flash que sea compatible con el firmware exacto.

## Identifica el subrango

- **3.56–4.74:** las herramientas web actuales pueden exigir primero un firmware intermedio compatible. No elijas HFW/OFW ni actualices sin seguir la guía vigente para tu versión exacta.
- **4.75–4.92:** ConsoleMods indica soporte para PS3 Toolset clásico en este rango, sujeto a que el servicio esté operativo.
- **4.93:** ConsoleMods documenta ps3tool.com / Flash Writer como método alternativo. En consolas NAND hay una particularidad importante: después del parcheo puede entrar en Safe Mode hasta reinstalar el firmware. No avances sin comprender y preparar la recuperación.
- **Superior a lo que cubran las herramientas vigentes:** detente; espera una actualización de herramientas o consulta a un técnico con flasher NAND.

## Requisitos

- Conexión a Internet durante el uso de la herramienta web.
- Navegador de PS3 preparado según la guía.
- USB FAT32/MBR.
- PyPS3Checker en el ordenador.
- Alimentación estable.
- Dump NAND completo, verificado y guardado en dos ubicaciones antes de escribir ningún parche.

## Orden obligatorio

1. Confirma el firmware exacto.
2. Abre la guía ConsoleMods actualizada y comprueba el método específico para esa versión.
3. Identifica el tipo de flash: CECHG04 = NAND.
4. Crea y verifica el dump NAND.
5. Solo si todas las comprobaciones pasan, ejecuta el método de parcheo documentado.
6. Instala un CFW compatible siguiendo la guía oficial del proyecto.

## Seguridad

La escritura de NAND puede dejar la consola inutilizable si se hace mal. No pruebes herramientas al azar, no uses un dump ajeno y no selecciones NOR. Si la guía de tu firmware no coincide exactamente con lo que ves en pantalla, cancela.

## Fuentes

- https://consolemods.org/wiki/PS3:Installing_CFW
- https://consolemods.org/wiki/PS3:PS3_Toolset
- https://ps3tool.com/
- https://ps3.projects.regdev.me/flashdumper/index_nand.html

**Si tu firmware es 3.55 o inferior, usa la Ruta A.**
