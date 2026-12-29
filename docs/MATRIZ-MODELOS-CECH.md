# Matriz de modelos PS3 — CFW, HEN y tipo de flash

**Matriz orientativa de identificación. No es autorización para instalar CFW/HEN.** La revisión exacta de placa y el resultado de las herramientas vigentes prevalecen sobre cualquier tabla resumida.

## Familias conocidas

| Familia | Modelos habituales | Orientación general | Comprobación obligatoria |
|---|---|---|---|
| FAT | CECHA–CECHQ | Muchos modelos retail admiten CFW tradicional | Modelo completo, revisión de placa, NAND/NOR, firmware y estado de BD |
| Slim | CECH-20xx | CFW tradicional generalmente compatible | Firmware actual, placa y flash |
| Slim | CECH-21xx | CFW tradicional generalmente compatible | Firmware actual, placa y flash |
| Slim | CECH-25xx | CFW condicional | MinVerChk y compatibilidad real; no asumir por prefijo |
| Slim | CECH-30xx | Normalmente HEN, no CFW tradicional | Revisión y firmware/HFW admitido |
| Super Slim | CECH-40xx/42xx/43xx | Normalmente HEN | Sufijo, revisión, firmware y tipo de almacenamiento |

Esta tabla no cubre todas las variantes regionales, placas sustituidas, unidades de desarrollo/test, reparaciones con motherboard cambiada ni casos raros. Si hay discrepancia, marca el caso como **DESCONOCIDO** y no continúes hasta identificarlo.

## NAND, NOR y eMMC

- **NAND:** modelos FAT CECHA/B/C/E/G documentados.
- **NOR:** otros modelos FAT documentados y diversas Slim; la asignación debe confirmarse por modelo/placa.
- **eMMC:** presente en algunas Super Slim; no debe confundirse con NOR.
- Nunca deduzcas la memoria solo por la forma exterior de la consola. Consulta el diagrama de hardware y confirma con una herramienta apropiada para esa placa.
- La CECHG04 del caso fundador usa NAND. Esa particularidad no se extrapola a todas las PS3.

## Reglas para decidir CFW/HEN

1. Registra el código CECH completo, incluyendo sufijos.
2. Comprueba que etiqueta, información del sistema y placa coinciden.
3. Identifica NAND/NOR/eMMC con fuente técnica fiable.
4. Registra el firmware instalado; no lo confundas con el mínimo de fábrica.
5. En modelos condicionales, comprueba MinVerChk y una matriz/herramienta vigente.
6. Verifica que el método y la versión de la herramienta siguen admitidos para ese firmware concreto.
7. Si la consola tiene CFW/HEN previo, historial de brick, controladora BD averiada o placa cambiada, sigue la casuística correspondiente.

**NoBD:** que el lector no lea discos no demuestra que la consola necesite NoBD. Distingue lente, mecanismo, conexión y controladora BD. NoBD solo se contempla tras diagnóstico y verificación de compatibilidad.

## Fuentes técnicas

- PS3 Developer Wiki — [Flash hardware](https://www.psdevwiki.com/ps3/Flash_%28Hardware%29)
- PS3 Developer Wiki — [SKU models](https://www.psdevwiki.com/ps3/SKU_Models)
- ConsoleMods — [Getting Started](https://consolemods.org/wiki/PS3:Getting_Started)
- ConsoleMods — [Firmwares](https://consolemods.org/wiki/PS3:Firmwares)

Las compatibilidades y herramientas cambian con el tiempo. Revisa las fuentes originales en cada compilación del kit y registra la fecha de verificación.
