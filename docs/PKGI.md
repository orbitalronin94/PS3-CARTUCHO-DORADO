# PKGi PS3 — tienda de homebrew y contenido autorizado

**Versión fijada por el empaquetador: v1.5.0.** El activo se obtiene de la Release oficial:
https://github.com/bucanero/pkgi-ps3/releases/tag/v1.5.0

PKGi PS3 permite buscar, filtrar y seleccionar paquetes para descargarlos directamente en la PS3. Tiene traducción española y puede descargar/instalar archivos PKG. La versión 1.5.0 incorpora mejoras de descargas en segundo plano (requiere Cobra/Mamba/PS3HEN con PS3MAPI para que empiecen inmediatamente).

## Catálogo incluido en el Cartucho Dorado

El empaquetador crea `02_PKGI_DATABASE/pkgi_apps.txt` con tres aplicaciones homebrew incluidas en el propio ZIP:
- PKGi PS3.
- webMAN MOD.
- Apollo Save Tool.

El archivo usa el formato CSV predeterminado documentado por PKGi. Tamaños y SHA-256 se calculan sobre los mismos PKG incluidos en el paquete. Las URLs de la base apuntan a Releases oficiales de sus respectivos autores.

Para que PKGi lo lea, copia `pkgi_apps.txt` a:
`/dev_hdd0/game/NP00PKGI3/USRDIR/pkgi_apps.txt`

Puedes transferirlo por FTP con webMAN MOD o mediante un gestor de archivos homebrew. No sustituyas la base de datos por listas de procedencia dudosa.

## Fuentes permitidas para ampliar el catálogo

- Homebrew cuyo autor permita redistribución.
- Demos publicadas gratuitamente por sus titulares.
- Freeware autorizado.
- Aplicaciones de código abierto.
- Contenido de dominio público.

No configures listas que distribuyan juegos comerciales, DLC, licencias o material protegido sin autorización. Ser propietario de un disco no convierte automáticamente en autorizada una descarga desde un tercero.

Documentación y formato:
https://github.com/bucanero/pkgi-ps3
