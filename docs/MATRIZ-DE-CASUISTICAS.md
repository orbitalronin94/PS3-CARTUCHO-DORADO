# Matriz de casuísticas — Cartucho Dorado

El repositorio se organiza en dos dimensiones: **firmware** y **estado/modelo de la consola**. La ruta de firmware no basta por sí sola para decidir qué instalar.

## 1. Selección inicial

| Dato | Qué cambia | Regla |
|---|---|---|
| Firmware actual ≤ 3.55 | Ruta de instalación CFW | Abrir Ruta A y comprobar compatibilidad del modelo |
| Firmware actual > 3.55 | Método previo de parcheo | Abrir Ruta B y comprobar herramienta para esa versión exacta |
| Modelo FAT / Slim / Super Slim | Compatibilidad CFW/HEN y tipo de flash | No extrapolar la guía de una CECH a otra |
| NAND o NOR | Método y tamaño/formato del dump | Identificar por modelo; nunca elegir a ojo |
| Lector BD averiado | Posible instalación NoBD y funciones afectadas | Diagnosticar placa controladora y estado del bus antes |
| Lector BD ausente/desconectado | Compatibilidad NoBD | Requiere ruta específica; no es lo mismo que lente gastada |
| Wi-Fi/Bluetooth averiados | Puede impedir ciertos procesos y emparejamiento | Resolver antes de elegir método de instalación |
| Consola con CFW ya instalado | Actualización/mantenimiento | No repetir el exploit inicial; identificar CFW y versión |
| Consola con HEN | Ruta HEN | No instalar CFW ni plugins de CFW como si fuera lo mismo |

## 2. Carpetas y rutas

- `RUTA_A_FIRMWARE_355_O_ANTERIOR/`: paquete autónomo para firmware actual 3.55 o inferior.
- `RUTA_B_FIRMWARE_SUPERIOR_A_355/`: paquete autónomo para firmware actual superior a 3.55.
- `CASOS/`: guías según averías y variantes de hardware.
- `docs/`: documentación maestra común.

Cada carpeta de firmware replica la documentación y los recursos comunes para que se pueda descargar y consultar de forma independiente. Las guías específicas de modelo/avería complementan la ruta; no la sustituyen.

## 3. Cómo añadir una casuística nueva

Cada caso debe incluir:
1. Modelos y revisiones confirmados.
2. Tipo de flash y método de dump.
3. Compatibilidad CFW/HEN/NoBD verificada con fuentes actuales.
4. Síntomas que permiten distinguir la avería.
5. Procedimiento de recuperación y condiciones de parada.
6. Fuentes originales y fecha de revisión.

No se añadirán instrucciones de flasheo específicas mientras no exista evidencia verificable para ese modelo y firmware.

## 4. Prioridad de seguridad

No actualices para “ponerte al día”. No escribas flash sin dump completo validado. No uses archivos de otra consola. Si el modelo, firmware o tipo de flash no encaja exactamente, detente y abre una incidencia con los datos.


## 5. Ruta C — HEN
- `RUTA_C_HEN_MODELOS_NO_COMPATIBLES/`: modelos que no admiten CFW tradicional por software (p. ej., CECH-30xx y Super Slim).
- En firmware 4.93, el perfil documentado es HFW 4.93.1 + PS3HEN 3.6.0 estable.
- CECH-25xx no se clasifica automáticamente como HEN: se comprueba su mínimo de fábrica.
