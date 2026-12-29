# PS3 Golden Cartridge — Multiroute PS3 homebrew and recovery kit

A community-maintained, safety-first reference for identifying a PS3 model, choosing a CFW or HEN path, diagnosing hardware issues, and preparing a USB homebrew kit.

**Start here:** do not install firmware until you know the exact CECH model, current firmware, CEX/DEX state, CFW eligibility, and NAND/NOR/eMMC type.

## Download the USB folder

Open [USB/](USB/LEEME-USB.md). Download the repository archive from **Code → Download ZIP**, extract it, then copy the contents of the `USB/` directory to the root of a FAT32 USB drive. GitHub provides repository folders through its standard archive download; the project does not require a separate custom ZIP.

The USB folder includes the exploit/toolset selector, NAND and recovery notes, firmware source guidance, and a script to download and SHA-256-check the official homebrew PKGs.

## Routes
- [Route A — CFW direct, current firmware 3.55 or lower](RUTA_A_FIRMWARE_355_O_ANTERIOR/README.md)
- [Route B — CFW with a firmware-specific flash method](RUTA_B_FIRMWARE_SUPERIOR_A_355/README.md)
- [Route C — HEN for models not eligible for traditional CFW](RUTA_C_HEN_MODELOS_NO_COMPATIBLES/README.md)

## Exploit tools
- [PS3Xploit / PS3 Toolset / ps3tool.com selector](USB/01_LIBERACION/EXPLOITS-WEB.md)
- Classic PS3 Toolset: 4.75–4.92.
- ps3tool.com: documented by ConsoleMods for 4.80–4.93.
- PS3Xploit Flash Writer 4.93 is a separate method with HFW 4.93.1 requirements.

## Compatibility and support
- [CECH model matrix](docs/MATRIZ-MODELOS-CECH.md)
- [Firmware and case matrix](docs/MATRIZ-DE-CASUISTICAS.md)
- [CECHG04 model sheet](docs/modelos/CECHG04.md)
- [Hardware, controller and recovery cases](CASOS/README.md)
- [Contributing evidence and new cases](CONTRIBUTING.md)

## Safety rules
- Never install a PUP based only on the console being FAT/Slim/Super Slim.
- Never confuse current firmware with minimum factory firmware.
- Never select NAND/NOR by guesswork.
- A disc-reading failure does not automatically mean the Blu-ray logic board is faulty; do not choose NoBD without diagnosis.
- Do not flash without a full dump and integrity check.
- No firmware PUP, game, DLC, RAP/RIF licence, keys or console dumps are bundled.

## Project origin
This project began with one PS3 FAT CECHG04 whose Blu-ray drive stopped working after roughly a year of use. The console was bought around late 2009 or sometime in 2010 (exact date not confirmed). The goal is to give it a second life through homebrew and experimentation, while documenting procedures that may help owners of other PS3 models.

[Spanish documentation](README.md)
