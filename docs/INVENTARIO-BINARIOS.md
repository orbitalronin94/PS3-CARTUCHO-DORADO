# Inventario de instaladores y herramientas

## Instaladores homebrew base

| Componente | Versión | Origen oficial | SHA-256 |
|---|---:|---|---|
| PKGi PS3 | 1.5.0 | https://github.com/bucanero/pkgi-ps3/releases/tag/v1.5.0 | 6df193ab7d8ab3e907e6ccaba4a29e8236639a48171b4f63a1629d876a4f88c1 |
| webMAN MOD | 1.47.50 | https://github.com/aldostools/webMAN-MOD/releases/tag/1.47.50 | fa6ecc561bebd666555828fabcab4c6443790c57ef69b0c970a60c2ce787b995 |
| Apollo Save Tool | 2.5.0 | https://github.com/bucanero/apollo-ps3/releases/tag/v2.5.0 | 3a60f9e13974a161039d46a29439fe54059b9c92227aadebf224331a72bd3be9 |

Estas tres descargas ya fueron verificadas por SHA-256 en GitHub Actions. El artefacto generado por Actions contiene los tres PKG reales; eso no significa que estén commiteados como binarios en Git. La carpeta USB del repositorio mantiene los enlaces, instrucciones y script de descarga.

## Aplicaciones adicionales

- **IRISMAN 4.91.2:** existe un PKG oficial en la Release 4.91. El upstream declara soporte para CFW/HFW 4.91; no se presenta como validado para 4.93. Descargar solo si tu entorno coincide y tras revisar la release: https://github.com/aldostools/IRISMAN/releases/tag/4.91
- **Movian:** descarga desde el sitio oficial y revisa notas de versión: https://apps.movian.eu/
- **RetroArch PSX CE:** consulta la release y requisitos del proyecto: https://github.com/crystalct/RetroArch_PSX_CE/releases
- **PyPS3tools:** herramienta para PC; no es un instalador PS3: https://github.com/littlebalup/PyPS3tools

## Herramientas de liberación web

PS3 Toolset clásico, ps3tool.com y PS3Xploit Flash Writer son herramientas distintas. Se usan online y no son PKG de homebrew para instalar desde Package Manager. Consulta `USB/01_LIBERACION/EXPLOITS-WEB.md`.

## No incluido deliberadamente

- PUP de Sony, HFW o CFW: la versión depende del firmware y del método exacto.
- Dumps NAND/NOR, IDPS, claves, RAP/RIF.
- Juegos comerciales, DLC, catálogos no autorizados o contenido de terceros.

Cada binario que se añada al conjunto debe tener fuente upstream, versión fija, licencia revisada, hash verificado y nota de compatibilidad. Si falta cualquiera de esos datos, se mantiene como enlace externo, no como binario incluido.
