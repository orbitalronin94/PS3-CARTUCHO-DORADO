# Paquete completo CECHG04

El paquete recomendado para el caso fundador es **un único ZIP completo**, no varios ZIP pequeños que obliguen a adivinar qué ruta corresponde.

Nombre generado por Actions: `PS3_CARTUCHO_DORADO_CECHG04_COMPLETO.zip`.

Incluye documentación de las tres rutas:
- Ruta A: CFW directo para firmware instalado 3.55 o inferior, si procede.
- Ruta B: CFW para firmware superior, con subrutas 3.56–4.91, 4.92 y 4.93.
- Ruta C: HEN como alternativa documentada.
- Ficha CECHG04, NAND, recuperación, lector Blu-ray, NoBD, mando y homebrew.
- Catálogo general para escalar a otros modelos.

Incluye tres instaladores homebrew reales (PKGi PS3 1.5.0, webMAN MOD 1.47.50 y Apollo Save Tool 2.5.0), descargados de las Releases oficiales y comprobados mediante SHA-256. No contiene PUP, HFW/CFW, dumps NAND, claves, juegos comerciales, DLC ni licencias RAP/RIF. Esos elementos no deben copiarse a ciegas: dependen de firmware, modelo, estado de la consola y derechos de distribución.

El ZIP se genera mediante [GitHub Actions](https://github.com/orbitalronin94/PS3-CARTUCHO-DORADO/actions/workflows/build-kit.yml). Cada ejecución publica el ZIP y su SHA-256 como artefactos temporales (retención de 90 días). Solo se considerará listo cuando una ejecución termine correctamente y se compruebe el artefacto.


Los instaladores incluidos no significan que debas instalarlos todos. Revisa las notas de cada proyecto y la compatibilidad con CFW/HEN. Las carpetas de rutas contienen guías y estructura; los firmware de Sony y herramientas de flasheo que requieren selección por versión se mantienen como descargas externas verificables.
