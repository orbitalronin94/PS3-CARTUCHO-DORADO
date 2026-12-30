# CARTUCHO DORADO — README PRINCIPAL DEL USB

**Lee este archivo antes de instalar nada.** Este kit está preparado para la PS3 FAT CECHG04 (NAND), pero conserva rutas separadas para otros modelos y firmwares. No tienes que instalarlo todo: identifica tu caso y utiliza solo la ruta indicada.

## 1. Preparar el pendrive

- Memoria recomendada para este kit: 8 GB.
- Tabla de particiones: MBR.
- Sistema de archivos: FAT32.
- Copia el contenido de la carpeta `USB/` directamente a la raíz del pendrive.
- Conserva los nombres y subcarpetas. No mezcles archivos de rutas distintas.
- No ejecutes scripts en la PS3: los scripts de descarga se ejecutan en Linux/Termux/PC.

## 2. Identifica tu consola antes de elegir una ruta

En la PS3 abre **Ajustes → Ajustes del sistema → Información del sistema** y apunta la versión exacta del software. No confundas firmware instalado con firmware mínimo de fábrica (MinVerChk).

Para este kit, el caso principal es:

| Dato | CECHG04 |
|---|---|
| Familia | FAT |
| Flash | **NAND** |
| CFW tradicional | Compatible |
| Ruta habitual | CFW, según firmware actual |
| Lector Blu-ray | Avería conocida; falta diagnosticar si afecta solo al mecanismo o también a la controladora |

Si la etiqueta y la placa no coinciden (por ejemplo, por un cambio de placa), detente y confirma el hardware real.

## 3. Selector: sigue solo una ruta

| Firmware instalado | Ruta que debes abrir | Qué hacer |
|---|---|---|
| 3.55 o inferior | Ruta A | CFW CEX directo compatible. No necesitas exploit web para parchear la flash. |
| 3.56–4.74 | Ruta B1 | CECHG04 con OFW 4.46: sigue exclusivamente [la ruta personalizada 4.46 → HFW 4.93.1 → Flash Writer NAND → CFW NoBD](01_LIBERACION/RUTA_CECHG04_OFW446_A_CFW493_NOBD.md). |
| 4.75–4.92 | Ruta B2 | PS3 Toolset clásico (si está operativo y admite esa versión), respaldo NAND y comprobación antes de parchear. |
| 4.93 | Ruta B3 | Método específico 4.93: ps3tool.com o Flash Writer 4.93/HFW 4.93.1. Son métodos distintos; no mezcles sus archivos ni pasos. |
| Superior o sin soporte confirmado | DETENERSE | No actualizar ni escribir flash hasta que exista una ruta verificada. |

**Importante para CECHG04:** seleccionar siempre NAND cuando la herramienta pregunte por el tipo de flash. Nunca NOR.

**No actualices a 4.93 solo por tener la versión más nueva.** Si estás en 4.92 o inferior, no cambies de firmware sin comprobar primero qué método ofrece menos riesgo y está confirmado para tu versión. PS3 Toolset clásico llega hasta 4.92; para 4.93 se necesita el método específico documentado.

## 4. Orden obligatorio de trabajo

1. **Diagnóstico:** confirmar modelo, firmware instalado y estado general. Ejecutar MinVerChk solo para conocer el mínimo de fábrica si hace falta.
2. **Elegir ruta:** A, B1, B2 o B3. No ejecutar dos rutas a la vez.
3. **Preparar recuperación:** mando USB funcional, alimentación estable y acceso a Recovery/Safe Mode.
4. **Respaldar NAND:** crear dump completo de esta consola, guardar dos copias fuera de ella y calcular SHA-256.
5. **Verificar NAND:** comprobar el dump con PyPS3Checker. Si hay errores, advertencias relevantes, tamaño incorrecto o copias distintas, PARAR. No parchear.
6. **Parchear e instalar CFW:** seguir la guía exacta del método y firmware elegidos. No usar archivos de otra PS3.
7. **Primer arranque:** comprobar que XMB inicia correctamente y que la versión de CFW corresponde al paquete elegido.
8. **Instalar solo las aplicaciones elegidas:** usar la sección 04. No instalar HEN encima de una ruta CFW ni aplicaciones incompatibles con el entorno.
9. **Decisión NoBD de esta CECHG04:** el usuario ha elegido desactivar Blu-ray mediante CFW NoBD para no abrir la consola. Que el mecanismo no trague discos no demuestra por sí solo que la controladora esté averiada; NoBD desactiva la funcionalidad Blu-ray y no repara el mecanismo. Seguir la guía personalizada y asumir esa limitación.
10. **Recuperar contenido propio:** utilizar copias de seguridad de juegos físicos que poseas y contenido digital adquirido con tu cuenta. No descargar juegos comerciales de catálogos no autorizados.

## 5. Qué hay en cada carpeta

- `01_LIBERACION/`: selector de herramientas web. Para esta consola, seguir `RUTA_CECHG04_OFW446_A_CFW493_NOBD.md`. El Flash Writer 4.93 se autoaloja en red local; no es un PKG.
- `02_COPIAS_Y_DIAGNOSTICO/`: respaldo, validación y recuperación.
- `03_FIRMWARE/`: instrucciones para obtener el PUP adecuado. No instales un PUP por estar dentro de una carpeta: debe coincidir con modelo, región, tipo CEX y método.
- `04_APLICACIONES/`: PKG homebrew y script para descargarlos/verificar hashes. Instala solo lo que necesites y sea compatible con tu CFW/HEN.
- `05_HERRAMIENTAS_ADICIONALES/`: utilidades auxiliares, IRISMAN y ManaGunZ Mod; revisa su guía de compatibilidad antes de instalar.

## 6. Aplicaciones: orden recomendado tras liberar

No son necesarias para liberar la consola. Una vez que el CFW arranque correctamente:

1. **webMAN MOD**: gestión de juegos, temperaturas y funciones Cobra; opcional.
2. **ManaGunZ Mod build 639**: gestor avanzado diseñado para bibliotecas grandes de PS1, PS2, PS3, PSP y ROMs; integra núcleos RetroArch. Es un fork comunitario que reemplaza al ManaGunZ original. **Solo incluir como opción para CFW**: probado por su autor en Evilnat 4.93 CFW; HEN no está probado. No lo instales junto al ManaGunZ original ni lo elijas hasta confirmar firmware y entorno.
3. **IRISMAN 4.91**: gestor alternativo; comprobar compatibilidad antes de instalar.
4. **Apollo Save Tool**: gestión y respaldo de partidas; opcional.
5. **PKGi**: cliente de contenido. Úsalo únicamente con contenido que tengas derecho a descargar; los catálogos y servidores externos no están controlados por este proyecto.
6. **Movian / RetroArch**: opcionales, según uso y compatibilidad.

No instales todos por obligación. Elige un gestor principal (webMAN MOD o ManaGunZ Mod; no hace falta duplicar gestores) y Apollo como utilidad separada. En esta CECHG04 primero confirmaremos el firmware y el CFW antes de activar ManaGunZ Mod.

## 7. Seguridad: condiciones para detenerse

- No escribir NAND sin dump completo y validado.
- No usar NAND/NOR, PUP, parches ni dumps de otra consola.
- No mezclar PS3 Toolset clásico, ps3tool.com y Flash Writer: tienen flujos diferentes.
- No apagar ni desenchufar durante una lectura/escritura de flash o instalación de firmware.
- En esta CECHG04 se ha elegido NoBD de forma consciente; no confundir esa decisión con un diagnóstico confirmado de la controladora. NoBD desactiva el subsistema Blu-ray.
- Si la herramienta muestra una versión no admitida, un error de lectura o instrucciones distintas de esta guía, detenerse y revisar fuentes actuales.

## 8. Licencias, terceros y contenido

Las aplicaciones son proyectos independientes y conservan sus propias licencias. Este kit no garantiza ni controla catálogos, listas, plugins, servidores o archivos aportados por terceros. El usuario debe comprobar la procedencia, licencia y derechos de cada contenido. La propiedad de un disco físico no autoriza automáticamente cualquier descarga externa.

No se distribuyen juegos comerciales, DLC, RAP/RIF, credenciales, claves, dumps de consolas, firmware Sony ni firmware personalizado de terceros. Los binarios que no puedan redistribuirse legalmente se obtienen desde la publicación oficial del autor.

## 9. Fuentes que debes comprobar el día de uso

- PS3Xploit Team: https://www.ps3xploit.me/
- PS3 Toolset clásico: https://www.ps3toolset.com/
- Herramienta web 4.93: https://ps3tool.com/
- Guía CFW y advertencias NAND: https://consolemods.org/wiki/PS3:Installing_CFW
- Guía PS3 Toolset: https://consolemods.org/wiki/PS3:PS3_Toolset
- PS3HEN oficial: https://github.com/PS3Xploit/PS3HEN

---

**Regla de oro:** primero identificar, después respaldar, luego verificar y solo entonces modificar. Si no sabes qué ruta te corresponde, no instales nada todavía.
