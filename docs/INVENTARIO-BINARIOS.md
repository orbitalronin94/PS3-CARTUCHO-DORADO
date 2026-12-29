# Inventario de binarios incluidos por el empaquetador

El script `scripts/build-kit.sh` descarga versiones fijadas (no sigue etiquetas latest) de las Releases oficiales de GitHub.

| Componente | Versión fijada | Archivo | Tamaño publicado aprox. | Función |
|---|---:|---|---:|---|
| PKGi PS3 | 1.5.0 | pkgi-ps3.pkg | 1.95 MB | Catálogo/descarga de paquetes configurados por el usuario |
| webMAN MOD | 1.47.50 | webMAN_MOD_1.47.50_Installer.pkg | 15.24 MB | Plugin de gestión, FTP, servidor web y utilidades |
| Apollo Save Tool | 2.5.0 | apollo-ps3.pkg | 6.59 MB | Gestión de partidas guardadas |

Los tamaños son los publicados por GitHub Releases al comprobar el inventario el 29-12-2026; pueden variar si el upstream sustituye activos, por lo que el script comprueba que los ficheros descargados no estén vacíos y genera SHA-256 en cada compilación.

## No incluido deliberadamente

- CFW/PUP: firmware de la consola desconocido; no se puede escoger con seguridad.
- HFW/HEN: no es la ruta principal prevista para esta FAT compatible con CFW.
- IRISMAN 4.91: el último activo consultado corresponde a una versión antigua; no se incluye como instalador por defecto sin validar compatibilidad con el entorno final.
- Bases de datos PKGi: no existe un catálogo universal que garantice licencias. Se configura con fuentes de homebrew, demos, freeware y contenido autorizado.
- Juegos comerciales, DLC o licencias de terceros.

## Verificación

Dentro del ZIP se genera:
- `SHA256SUMS.txt`: hash por cada PKG.
- `MANIFEST_BINARIOS.txt`: fecha de generación y explicación.
- Archivo externo `PS3_CARTUCHO_DORADO_FULL.zip.sha256`: hash del ZIP completo.

Para verificar en Linux:
```bash
sha256sum -c PS3_CARTUCHO_DORADO_FULL.zip.sha256
```
