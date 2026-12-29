# Ficha de arranque rápido — completar al mirar el firmware

Esta hoja está pensada para que, cuando vuelvas a encender la consola, podamos elegir la ruta sin rehacer todo el diagnóstico. **Rellena solo lo que puedas leer; no cambies nada en la PS3.**

## 1. Identificación
- Modelo de la etiqueta: `CECHG04` (confirmar que coincide).
- Firmware actual (Ajustes → Ajustes del sistema → Información del sistema): `PENDIENTE`.
- Estado actual: `OFW / CFW / HEN / no sé`.
- XMB arranca normalmente: `sí / no`.
- Acceso a Ajustes: `sí / no`.

## 2. Estado físico
- Mando PS3 funcional por USB: `sí / no`.
- Teclado USB disponible: `sí / no`.
- Wi-Fi/Bluetooth de la PS3: `funciona / falla / desconocido`.
- Lector BD: `no lee / no traga discos / no expulsa / ausente / no comprobado`.
- La placa controladora del lector sigue instalada y es la original: `sí / no / no sé`.
- Otros errores o luces: `ninguno / describir`.

## 3. Selección inicial de ruta
- [ ] **Ruta A:** firmware actual 3.55 o inferior + modelo CFW-compatible.
- [ ] **Ruta B:** firmware superior a 3.55 + modelo CFW-compatible. Elegir subruta exacta: 3.56–4.91 / 4.92 / 4.93 / superior.
- [ ] **Ruta C:** modelo no compatible con CFW tradicional; HEN.
- [ ] **DETENER:** firmware/modelo/herramienta sin compatibilidad confirmada.

No marcar una ruta hasta confirmar modelo y firmware. En CECHG04 esperamos NAND; no seleccionar NOR.

## 4. Preparación común antes de liberar
- [ ] USB de 8 GB respaldado y preparado FAT32/MBR.
- [ ] Mando USB que funcione en XMB y Recovery/Safe Mode.
- [ ] Conexión a Internet disponible si la herramienta de esa ruta la requiere.
- [ ] Alimentación estable.
- [ ] Dump NAND completo guardado en dos ubicaciones.
- [ ] Hashes iguales y verificación PyPS3tools sin errores.
- [ ] CFW/HFW exacto y su hash contrastado con fuente primaria.
- [ ] Método de recuperación leído y entendido.

**No se instala ni se parchea nada mientras falte un requisito.** No actualices, no formatees el HDD y no entres en Recovery para experimentar.

## 5. Después de liberar
El ZIP incluye tres PKG homebrew fijados a versiones concretas: PKGi, webMAN MOD y Apollo Save Tool. Primero se instala el gestor/servicio necesario; Apollo es opcional. El mini catálogo incluido solo lista aplicaciones homebrew del propio kit. No incluye juegos comerciales, DLC ni licencias.

## 6. Datos que me puedes enviar en un solo mensaje
`CECHG04 confirmado; firmware: __; XMB: sí/no; mando USB: sí/no; lector: __; Wi-Fi/BT: __.`

Con esos datos se selecciona una sola subruta y se evita descargar o copiar archivos innecesarios.
