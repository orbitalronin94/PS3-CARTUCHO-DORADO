# Ruta B — firmware 4.93 (consolas CFW-compatibles)

Esta subruta es para modelos compatibles con CFW tradicional. CECHG04 es una FAT NAND; debe identificarse como NAND en la herramienta. No extrapoles esta guía a modelos HEN-only.

## Métodos documentados

ConsoleMods documenta dos vías para 4.93:

1. **ps3tool.com**: herramienta web basada en ingeniería inversa de PS3 Toolset, indicada para 4.80–4.93 OFW/HFW. No todas las funciones del Toolset original están implementadas.
2. **PS3Xploit Flash Writer 4.93**: requiere HFW 4.93.1. No usar con firmware anterior ni sustituirlo por el writer de otra versión.

La disponibilidad real de cada servicio debe comprobarse justo antes de iniciar. No se debe instalar HFW 4.93.1 como paso automático si la vía elegida no lo requiere.

## Descargas y fuentes

- ps3tool.com: https://ps3tool.com/
- Guía ConsoleMods: https://consolemods.org/wiki/PS3:Installing_CFW
- HFW 4.93.1 (solo para el método que lo requiere): https://www.ps3xploit.me/firmware/hfw/HFW_4.93.1_PS3UPDAT.PUP
- MD5 publicado de HFW 4.93.1: `D5B1F953972D0FBBBA5981181D5DD086`
- Flash Writer 4.93 y requisitos: https://www.psx-place.com/threads/ps3xploit-flash-writer-4-93-hfw-req.49967/
- CFW Evilnat 4.93 CEX y variantes: https://www.psx-place.com/threads/4-93-evilnat-w-cobra-v8-5-cex-pex-d-pex.39743/

## Advertencia específica para NAND

La guía actual de ConsoleMods advierte que, tras aplicar el parche en consolas NAND con firmware 4.93, puede entrar en Safe Mode tras cada reinicio hasta reinstalar el firmware. Prepara antes el mando USB funcional, el PUP CEX correcto y la recuperación completa. No improvises ni interrumpas el proceso.

## Lista previa obligatoria

- Modelo completo y compatibilidad CFW confirmados.
- Firmware actual confirmado como 4.93.
- Flash NAND confirmada (para CECHG04).
- Dump completo guardado en dos ubicaciones y verificado.
- PyPS3Checker sin errores pendientes.
- Mando USB funcional y acceso a Safe Mode probado.
- Método elegido y sus requisitos comprobados en su fuente original.

El kit no redistribuye PUP ni dumps. Descarga desde las fuentes enlazadas y verifica el hash publicado antes de utilizar cualquier archivo.
