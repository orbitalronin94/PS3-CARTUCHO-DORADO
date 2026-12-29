# Ruta B — archivos de liberación

## Perfil de esta ruta
Firmware actual superior a 3.55 en consola retail CFW-compatible. Primero se habilita el parcheo de flash con la herramienta compatible con el firmware; después se instala CFW.

## Archivos previstos para el perfil retail CECHG04 (NAND)
1. **HFW 4.93.1** como firmware intermedio cuando el firmware actual esté por debajo del rango admitido por el Flash Writer 4.93.
   - Fuente: https://consolemods.org/wiki/PS3:Firmwares
   - MD5 publicado: `D5B1F953972D0FBBBA5981181D5DD086`
2. **Flash Writer 4.93** para el parcheo, siguiendo su guía oficial y el procedimiento NAND.
   - Herramienta: https://xxevilnatxx.github.io/
   - Guía: https://consolemods.org/wiki/PS3:Installing_CFW
3. **Evilnat 4.93 Cobra 8.5 CEX**, variante CEX retail, como CFW final.
   - Fuente de referencia: https://consolemods.org/wiki/PS3:Firmwares
   - Guía complementaria: https://store.brewology.com/ps3/guides/cfw/

## Archivo para el USB
El firmware que se vaya a instalar se coloca en:
`PS3/UPDATE/PS3UPDAT.PUP`

No pongas HFW y CFW con el mismo nombre en el mismo directorio al mismo tiempo. Mantén cada fase separada y etiqueta los archivos fuera del USB para no confundirlos.

## Reglas específicas NAND
CECHG04 usa NAND. Selecciona NAND en la herramienta, nunca NOR. En 4.93, la guía advierte que después del parcheo NAND la consola puede entrar en Safe Mode hasta reinstalar el firmware. Prepara el acceso a Safe Mode y un mando USB funcional antes de empezar.

## Selección NoBD/NoBT
NoBD solo si se confirma fallo/ausencia de la placa lógica Blu-ray; NoBT solo si el Bluetooth está averiado. No selecciones variantes por una lente gastada o por el simple hecho de que el lector no lea discos. La variante CEX retail es la referencia para una consola CEX; D-PEX es para consolas DEX; PEX es una variante distinta y no debe elegirse sin una razón documentada.

## Integridad
HFW 4.93.1: MD5 publicado `D5B1F953972D0FBBBA5981181D5DD086`. La fuente consultada no proporciona un SHA-256 oficial para el PUP Evilnat 4.93; el kit no inventa hashes. Verifica el archivo con la información que publique la fuente original antes de copiarlo al USB.
