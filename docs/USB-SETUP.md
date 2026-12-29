# Preparar el USB de 8 GB e instalar el kit

## Antes de empezar

No empieces hasta que la consola tenga CFW instalado correctamente y verificado. Este documento no es el tutorial de liberación: consulta primero `LEEME-PRIMERO.md`, `RUTA-CFW.md` y `NAND.md`.

## 1. Preparar el USB

1. Haz copia de los archivos que haya en el USB: el formateo los borrará.
2. Formatea como **FAT32** con tabla de particiones **MBR**.
3. Descomprime el ZIP en el ordenador.
4. Abre la carpeta `PS3_CARTUCHO_DORADO`.
5. Entra en `04_PKGS`.
6. Copia estos tres archivos PKG a la raíz del USB (no dentro de otra carpeta):
   - `pkgi-ps3_v1.5.0.pkg`
   - `webMAN_MOD_1.47.50_Installer.pkg`
   - `apollo-ps3_v2.5.0.pkg`

Los PKG ocupan aproximadamente 24 MB en conjunto; el USB de 8 GB tiene espacio suficiente.

## 2. Instalar en la PS3

Con CFW funcionando:
1. Conecta el USB a la PS3.
2. Abre **Package Manager / Administrador de paquetes** en el XMB.
3. Entra en **Install Package Files / Instalar archivos PKG**.
4. Selecciona **Standard / Estándar** y elige el PKG de webMAN MOD.
5. Cuando termine, reinicia si el instalador lo solicita.
6. Repite con PKGi.
7. Instala Apollo solo si vas a utilizarlo.

Los nombres de los menús pueden variar ligeramente según el CFW. Si no aparece el PKG, comprueba FAT32/MBR, puerto USB y que el archivo esté en la raíz.

## 3. Activar el mini catálogo de PKGi

El ZIP contiene `02_PKGI_DATABASE/pkgi_apps.txt`. Ese archivo tiene entradas para los tres homebrew del kit y enlaza a los activos oficiales.

Después de instalar webMAN MOD:
1. Activa el servidor FTP de webMAN desde su configuración.
2. Averigua la IP local de la PS3 en Ajustes de red.
3. Desde un cliente FTP de tu ordenador o móvil, conecta a la IP de la PS3 (puerto habitual 21).
4. Copia `pkgi_apps.txt` a:
   `/dev_hdd0/game/NP00PKGI3/USRDIR/`
5. Cierra y vuelve a abrir PKGi. Si no aparece la categoría Aplicaciones, revisa el nombre exacto del archivo y la documentación de PKGi.

No abras el FTP a Internet ni reenvíes el puerto 21 en el router. Úsalo solo en tu red local y desactívalo al terminar.

## 4. Comprobar el paquete

En el ordenador, antes de copiar:
- Linux/macOS: `sha256sum -c PS3_CARTUCHO_DORADO_FULL.zip.sha256`
- Windows PowerShell: `Get-FileHash .\PS3_CARTUCHO_DORADO_FULL.zip -Algorithm SHA256` y compara el valor con el archivo .sha256.

Dentro del ZIP, `SHA256SUMS.txt` contiene hashes de los PKG.
