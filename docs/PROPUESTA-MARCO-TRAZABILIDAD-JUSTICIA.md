# Propuesta de marco para la trazabilidad, verificabilidad y asistencia inteligente de los procedimientos administrativos y judiciales

## Documento de propuesta técnica y normativa

**Naturaleza:** propuesta de marco funcional, tecnológico y organizativo.  
**Ámbito:** Administraciones públicas y órganos judiciales, dentro de sus respectivas competencias.  
**Principio rector:** que la confianza en una actuación pública pueda apoyarse en registros verificables, sin sustituir la valoración jurídica ni las garantías del procedimiento.

---

## Exposición de motivos

La transformación digital de la Administración de Justicia y de las Administraciones públicas no debe limitarse a reproducir electrónicamente los trámites existentes. Debe permitir que las actuaciones, documentos, comunicaciones y evidencias incorporados a un expediente puedan ser identificados, contextualizados y verificados de manera consistente.

Una parte relevante del tiempo de tramitación se consume en tareas instrumentales: localizar documentos, comprobar versiones, reconstruir secuencias de actuaciones, verificar firmas, aclarar incidencias de notificación, detectar duplicidades y solicitar nuevamente información que debería acompañar al expediente desde su origen. Estas operaciones son necesarias, pero no constituyen por sí mismas la resolución del asunto.

La presente propuesta establece un marco para reducir esa carga mediante dos capas complementarias:

1. **Verificación técnica determinista**, basada en procedimientos reproducibles para comprobar integridad, firmas, sellos temporales, secuencias, metadatos y correspondencia entre registros.
2. **Asistencia mediante inteligencia artificial ejecutada preferentemente en infraestructura local o bajo control institucional**, destinada a clasificar, extraer, comparar, resumir y señalar incidencias documentales, sin atribuirle potestad para decidir sobre hechos controvertidos, responsabilidad o consecuencias jurídicas.

La separación entre ambas capas es esencial. Una huella criptográfica puede acreditar que un archivo coincide con otro desde un determinado momento, pero no demuestra por sí sola que el contenido sea verdadero, que el dispositivo funcionara correctamente o que la captación refleje la totalidad de lo ocurrido. Del mismo modo, un sistema de inteligencia artificial puede localizar una contradicción aparente, pero no determinar por sí solo su relevancia jurídica ni resolverla.

El sistema propuesto no presume irregularidad ni mala fe de los operadores públicos o privados. Su finalidad es reducir la dependencia de reconstrucciones manuales y de afirmaciones no acompañadas de elementos verificables. La trazabilidad protege tanto a la ciudadanía como a los profesionales que actúan correctamente.

La tecnología deberá facilitar el control, la contradicción y la auditoría. No podrá convertirse en una fuente autónoma de autoridad probatoria ni en un mecanismo de decisión opaco.

---

## TÍTULO I. Disposiciones generales

### Artículo 1. Objeto

La presente propuesta tiene por objeto establecer un marco de trazabilidad y verificabilidad de las actuaciones administrativas y judiciales, así como regular la utilización auxiliar de sistemas de inteligencia artificial para reducir tareas documentales y mejorar la calidad de los expedientes.

### Artículo 2. Principios de aplicación

El sistema se regirá por los principios siguientes:

a) Integridad y autenticidad técnicamente verificables.  
b) Trazabilidad de las operaciones y conservación de su historial.  
c) Acceso efectivo a los elementos relevantes para las partes legitimadas.  
d) Interoperabilidad y utilización preferente de formatos abiertos.  
e) Minimización de datos y limitación de accesos.  
f) Supervisión humana y responsabilidad identificable.  
g) Neutralidad tecnológica y posibilidad de auditoría independiente.  
h) Proporcionalidad entre el nivel de garantía exigido y la naturaleza de la actuación.  
i) Separación entre comprobación técnica, inferencia automatizada y valoración jurídica.  
j) Evaluación mediante resultados medibles, sin menoscabo de derechos y garantías.

### Artículo 3. Ámbito y límites

El marco podrá aplicarse a expedientes administrativos, procedimientos sancionadores, comunicaciones, notificaciones, evidencias audiovisuales, documentos electrónicos y actuaciones judiciales, respetando las competencias, normas procesales y regímenes específicos que resulten aplicables.

Su implantación no modificará por sí misma las reglas legales sobre carga de la prueba, admisibilidad, valoración probatoria, presunciones, recursos ni competencias de los órganos administrativos o judiciales.

---

## TÍTULO II. Trazabilidad y verificación técnica

### Artículo 4. Registro de eventos

Las operaciones relevantes sobre un documento o evidencia deberán generar, cuando resulte proporcionado y técnicamente posible, un registro que identifique:

a) El objeto o documento afectado.  
b) La operación realizada.  
c) La fecha y hora, con referencia temporal verificable.  
d) El sistema o dispositivo que produjo el evento.  
e) La identidad funcional o credencial del operador, cuando proceda.  
f) El resultado de la operación y las incidencias detectadas.  
g) La relación con eventos anteriores y posteriores.

El registro deberá distinguir la creación, recepción, consulta, transformación, exportación, firma, comunicación y eventual eliminación o bloqueo del objeto.

### Artículo 5. Integridad y vinculación criptográfica

Podrán utilizarse funciones hash, firmas electrónicas, sellos de tiempo y encadenamiento de registros para permitir la detección de alteraciones y verificar la continuidad de los historiales.

La utilización de estas técnicas no constituirá, por sí sola, acreditación de la veracidad material del contenido, de la corrección del instrumento de medida, de la legalidad de la actuación ni de la integridad de aquello que no hubiera sido captado o registrado.

Las operaciones de transformación, conversión, compresión, anonimización o extracción deberán documentarse y mantener, cuando sea posible, la vinculación con el objeto de origen.

### Artículo 6. Evidencias procedentes de dispositivos

Los sistemas de captación o medición deberán documentar, en función de su naturaleza y regulación específica, los datos necesarios para reconstruir su funcionamiento: identificación del dispositivo, configuración relevante, estado de verificación, eventos de activación y desactivación, interrupciones, incidencias, exportaciones y operaciones de mantenimiento.

La ausencia de un dato deberá identificarse como tal. No podrá sustituirse por una inferencia automática presentada como hecho acreditado.

### Artículo 7. Historial y conservación

Los registros de trazabilidad deberán diseñarse para impedir o hacer detectable la modificación no documentada de eventos anteriores. La arquitectura podrá utilizar registros append-only, encadenamiento criptográfico u otras técnicas equivalentes.

La conservación estará sujeta a plazos legales, políticas de archivo, protección de datos y necesidades de defensa. La inmutabilidad técnica no justificará la conservación indefinida de datos personales.

### Artículo 8. Notificaciones y comunicaciones

Los sistemas deberán permitir reconstruir los elementos relevantes de cada notificación o comunicación, incluyendo:

a) Identificación del destinatario y, en su caso, de la persona receptora.  
b) Condición en la que se recibe o rechaza la comunicación, cuando sea exigible.  
c) Fecha, hora y modalidad de entrega.  
d) Intentos, avisos e incidencias.  
e) Identificación del operador o sistema interviniente.  
f) Justificante y relación con el documento efectivamente remitido.

La anotación informática de un estado como «entregado» no determinará automáticamente la validez jurídica de la notificación. Esta dependerá de los requisitos establecidos por la normativa aplicable y de las circunstancias acreditadas.

---

## TÍTULO III. Inteligencia artificial de asistencia bajo control institucional

### Artículo 9. Preferencia por el procesamiento local

En el tratamiento de expedientes que contengan información personal, reservada, sensible o sometida a deber de confidencialidad, se dará preferencia a sistemas de inteligencia artificial ejecutados en infraestructura local o en entornos cuya administración, seguridad y control efectivo correspondan a la institución competente.

La utilización de servicios externos requerirá una justificación específica de necesidad, seguridad, garantías contractuales, régimen de protección de datos, localización y transferencias, control de subencargados y posibilidad de auditoría. No se introducirán datos protegidos en servicios externos de propósito general sin habilitación y garantías suficientes.

La preferencia por el procesamiento local no impedirá el uso de servicios especializados cuando resulte legalmente admisible, técnicamente justificado y compatible con las garantías exigibles.

### Artículo 10. Funciones auxiliares

Los sistemas de inteligencia artificial podrán emplearse, entre otras, para las funciones siguientes:

a) Reconocimiento óptico de caracteres y transcripción de documentos o grabaciones, con indicación de incertidumbre.  
b) Clasificación documental y extracción de campos estructurados.  
c) Identificación de documentos ausentes, duplicados o aparentemente incompatibles.  
d) Comparación entre versiones y localización de divergencias.  
e) Detección de secuencias temporales incoherentes o metadatos discordantes.  
f) Preparación de índices, cronologías y resúmenes vinculados a sus fuentes.  
g) Recuperación de normativa y jurisprudencia desde repositorios autorizados, identificando versión, fecha y referencia.  
h) Señalamiento de cuestiones que requieren revisión humana.  
i) Preparación de borradores internos y tareas de apoyo administrativo, sujetos a revisión por personal competente.

Los resultados deberán permitir acceder al documento, fragmento, registro o fuente de los que proceden.

### Artículo 11. Funciones excluidas

La inteligencia artificial no podrá, por sí sola:

a) Declarar probados hechos controvertidos.  
b) Determinar la credibilidad de una persona o testimonio con efectos decisorios.  
c) Atribuir responsabilidad administrativa, civil o penal.  
d) Resolver sobre la admisibilidad o valoración jurídica definitiva de una prueba.  
e) Imponer sanciones, acordar medidas restrictivas o dictar resoluciones.  
f) Sustituir la motivación exigible al órgano competente.

Toda decisión con efectos jurídicos deberá ser adoptada por la autoridad competente, con motivación propia y posibilidad de control y recurso.

### Artículo 12. Procedencia y reproducibilidad de los resultados

Cuando un resultado de inteligencia artificial se incorpore al expediente o influya materialmente en su preparación, se conservará, en la medida proporcionada y técnicamente posible:

a) Identificación y versión del modelo.  
b) Fecha de ejecución y entorno de procesamiento.  
c) Instrucciones o configuración relevante.  
d) Fuentes documentales utilizadas.  
e) Resultado producido y modificaciones humanas posteriores.  
f) Limitaciones conocidas y nivel de incertidumbre cuando el sistema pueda estimarlo.

La conservación de estos datos permitirá reconstruir el proceso de asistencia sin exigir que un modelo probabilístico produzca siempre una respuesta idéntica. La reproducibilidad deberá entenderse de acuerdo con la naturaleza técnica del sistema y no como garantía absoluta de determinismo.

### Artículo 13. Supervisión, contradicción y control

Los resultados automatizados deberán identificarse como tales y distinguirse de los documentos originales y de las comprobaciones deterministas.

Las partes legitimadas podrán conocer la intervención material de estos sistemas, acceder a los elementos relevantes conforme a la normativa aplicable y formular alegaciones sobre errores, omisiones, sesgos o limitaciones.

La institución deberá establecer procedimientos de revisión humana, corrección, registro de incidencias y suspensión de sistemas que produzcan errores graves o resultados no fiables.

---

## TÍTULO IV. Arquitectura, seguridad e interoperabilidad

### Artículo 14. Arquitectura funcional

La arquitectura de referencia comprenderá, como mínimo, las capas siguientes:

1. **Ingesta y preservación:** recepción, identificación y conservación del documento original.
2. **Verificación determinista:** comprobación de hashes, firmas, sellos temporales, metadatos y secuencias.
3. **Procesamiento auxiliar:** OCR, clasificación, extracción y análisis asistido mediante IA local.
4. **Matriz de comprobaciones:** presentación estructurada de resultados, incidencias y elementos pendientes.
5. **Revisión profesional:** acceso a fuentes originales, contradicción, valoración y decisión por la persona u órgano competente.
6. **Auditoría:** registro de accesos, operaciones, versiones y cambios relevantes.

Estas capas deberán poder sustituirse o evolucionar de manera independiente, evitando dependencias innecesarias de un único proveedor.

### Artículo 15. Seguridad y protección de datos

La implantación deberá aplicar control de acceso por funciones, cifrado en tránsito y reposo, gestión segura de claves, segmentación de entornos, copias de seguridad, registro de accesos, gestión de vulnerabilidades y procedimientos de respuesta ante incidentes.

Los modelos locales no quedarán exentos de evaluación de riesgos. Deberán protegerse los pesos, los datos de entrenamiento o ajuste, los repositorios documentales, las interfaces y los registros de inferencia.

Se aplicarán los principios de minimización, limitación de finalidad, conservación limitada y protección de datos desde el diseño. La trazabilidad no habilitará el acceso indiscriminado a expedientes.

### Artículo 16. Interoperabilidad y herramientas de verificación

Se promoverán formatos abiertos, interfaces documentadas y herramientas que permitan verificar los registros sin depender exclusivamente del proveedor que los generó.

La ciudadanía, los profesionales y los órganos de control deberán disponer, en los términos legalmente procedentes, de mecanismos para comprobar la integridad de los objetos y consultar la información necesaria para ejercer sus derechos.

---

## TÍTULO V. Implantación, evaluación y mejora continua

### Artículo 17. Implantación progresiva

La implantación se realizará mediante proyectos piloto delimitados, con evaluación previa de impacto, análisis de riesgos, participación de profesionales y representación de usuarios cuando proceda.

Los pilotos deberán incluir una línea base anterior a la implantación, un grupo o procedimiento de comparación cuando sea viable, criterios de calidad, evaluación de errores y costes totales de propiedad.

No se considerará acreditada una mejora por el mero aumento del número de documentos procesados ni por la reducción del tiempo de una tarea aislada. Deberá evaluarse el efecto sobre el procedimiento completo y sobre las garantías de las personas afectadas.

### Artículo 18. Indicadores de seguimiento

Se medirán, al menos:

a) Porcentaje de documentos cuya integridad puede verificarse.  
b) Porcentaje de expedientes con trazabilidad completa de eventos relevantes.  
c) Expedientes completos en primera remisión.  
d) Tiempo medio y mediano dedicado a comprobaciones documentales.  
e) Horas profesionales recuperadas por expediente.  
f) Requerimientos de subsanación y solicitudes de documentación adicional.  
g) Incidencias detectadas antes de la remisión y durante la revisión.  
h) Tasa de falsos positivos y falsos negativos de los sistemas auxiliares.  
i) Tiempo total de tramitación, mediana y percentil 90.  
j) Coste total por expediente y coste de infraestructura.  
k) Acceso efectivo de las partes a los elementos relevantes.  
l) Incidencias de seguridad, privacidad y disponibilidad.

Ningún objetivo de velocidad o ahorro podrá compensar un deterioro de las garantías procesales, de la calidad de la decisión o del derecho de defensa.

---

## ANEXO I. Modelo de matriz de comprobación

La matriz no emitirá una conclusión jurídica global. Presentará resultados verificables y señalará qué extremos requieren valoración.

| Elemento | Comprobación | Resultado posible | Alcance |
|---|---|---|---|
| Documento | Hash coincidente | VERIFICADO / INCIDENCIA / NO DETERMINABLE | Coincidencia entre objetos comparados |
| Firma | Validación criptográfica | VERIFICADO / INCIDENCIA / NO DETERMINABLE | Validez técnica según política y momento |
| Sello temporal | Validación de fuente y cadena | VERIFICADO / INCIDENCIA / NO DETERMINABLE | Referencia temporal acreditada |
| Dispositivo | Identificación y estado documentado | VERIFICADO / INCIDENCIA / NO DETERMINABLE | Datos de identificación y mantenimiento disponibles |
| Secuencia | Continuidad de eventos | VERIFICADO / INCIDENCIA / NO DETERMINABLE | Coherencia del historial registrado |
| Notificación | Requisitos documentales | VERIFICADO / INCIDENCIA / NO DETERMINABLE | Hechos registrados, no validez jurídica automática |
| IA | Resultado vinculado a fuentes | VERIFICADO / INCIDENCIA / NO DETERMINABLE | Procedencia y revisión del resultado auxiliar |

**Estados:**

- **VERIFICADO:** la comprobación técnica definida se ha superado con los datos disponibles.
- **INCIDENCIA:** se ha detectado una discrepancia, fallo o incumplimiento del criterio técnico.
- **NO DETERMINABLE:** los datos disponibles no permiten realizar una comprobación concluyente.

No se utilizará el estado «VERIFICADO» como sinónimo de «hecho jurídicamente probado».

---

## ANEXO II. Modelo económico y estimación de capacidad recuperable

### 1. Finalidad de la estimación

La finalidad económica de la propuesta no consiste en prometer una reducción automática del presupuesto del Ministerio, sino en estimar la capacidad profesional que podría recuperarse al reducir tareas repetitivas de búsqueda, cotejo, reconstrucción y subsanación documental.

El tiempo liberado podría reasignarse a actividades de mayor valor público: impulso de procedimientos pendientes, revisión de expedientes complejos, atención a ciudadanos, ejecución de resoluciones, reducción de pendencia y mejora de la calidad de las actuaciones.

La recuperación de horas no equivale automáticamente a ahorro presupuestario en efectivo. Solo se convierte en ahorro monetario directo cuando permite reducir gastos efectivamente evitables, como horas extraordinarias, servicios externos, duplicidades contractuales, costes de reprocesamiento o necesidades futuras de contratación. En los demás casos representa capacidad de trabajo recuperada.

### 2. Fórmula de cálculo

Se utilizará la siguiente fórmula:

**Horas recuperables = expedientes anuales elegibles × proporción de expedientes afectados × horas ahorradas por expediente afectado.**

**Valor económico equivalente = horas recuperables × coste laboral completo por hora.**

El coste laboral completo deberá calcularse con datos oficiales de cada categoría profesional e incluir, según el método presupuestario utilizado, retribuciones, cotizaciones y costes asociados. No deberá confundirse con el salario neto ni con el coste marginal de una hora extraordinaria.

### 3. Escenarios ilustrativos

Para mostrar órdenes de magnitud se adopta una base hipotética de 100.000 expedientes elegibles al año. No se afirma que ese sea el volumen real de expedientes afectados ni que todos los procedimientos sean susceptibles de automatización.

| Escenario | Expedientes afectados | Horas ahorradas por expediente | Coste completo por hora | Horas recuperadas | Valor equivalente |
|---|---:|---:|---:|---:|---:|
| Prudente | 5.000 (5 %) | 1 | 25 € | 5.000 | 125.000 € |
| Intermedio | 10.000 (10 %) | 2 | 32 € | 20.000 | 640.000 € |
| Alto | 20.000 (20 %) | 3 | 40 € | 60.000 | 2.400.000 € |

Los importes son valores equivalentes de capacidad profesional, no ahorros presupuestarios garantizados. Los porcentajes, tiempos y costes horarios son hipótesis de cálculo que deberán sustituirse por mediciones reales.

### 4. Escala por volumen anual

Manteniendo exactamente los mismos supuestos, el resultado escala de la siguiente forma:

| Expedientes elegibles al año | Escenario prudente | Escenario intermedio | Escenario alto |
|---:|---:|---:|---:|
| 100.000 | 5.000 h / 125.000 € | 20.000 h / 640.000 € | 60.000 h / 2.400.000 € |
| 500.000 | 25.000 h / 625.000 € | 100.000 h / 3.200.000 € | 300.000 h / 12.000.000 € |
| 1.000.000 | 50.000 h / 1.250.000 € | 200.000 h / 6.400.000 € | 600.000 h / 24.000.000 € |

La tabla no constituye una previsión de ahorro para el conjunto de la Justicia española. Su utilidad es mostrar la sensibilidad del resultado al volumen real de expedientes elegibles y a la reducción de trabajo que pueda demostrarse.

### 5. Equivalencia en capacidad profesional

A efectos exclusivamente ilustrativos, si se considera una disponibilidad anual de 1.650 horas productivas por equivalente a jornada completa, las horas recuperadas en una base de 100.000 expedientes representarían:

| Escenario | Horas recuperadas | Equivalentes de jornada completa |
|---|---:|---:|
| Prudente | 5.000 | 3,0 |
| Intermedio | 20.000 | 12,1 |
| Alto | 60.000 | 36,4 |

Esta equivalencia no implica que puedan suprimirse puestos ni que las horas se concentren en una misma unidad. La capacidad se distribuirá entre órganos, categorías y territorios, y deberá planificarse su reasignación.

### 6. Costes que deben descontarse

La evaluación económica deberá incluir el coste total de propiedad:

- Servidores, almacenamiento, redes y sistemas de respaldo.
- Aceleradores de IA cuando sean necesarios, sin presuponer que todos los casos los requieren.
- Desarrollo, integración, migración y adaptación de sistemas existentes.
- Seguridad, auditorías, pruebas de penetración y gestión de claves.
- Licencias, soporte, mantenimiento y actualización de modelos.
- Personal técnico, formación y asistencia a usuarios.
- Evaluación de calidad, revisión humana y gestión de errores.
- Consumo energético, continuidad de servicio y renovación de equipos.
- Costes de interoperabilidad y salida de proveedores.

El uso de IA local puede reducir la exposición de expedientes a terceros y limitar costes variables por consulta, pero no es gratuito: exige inversión, operación, seguridad y personal especializado. La comparación deberá enfrentar el coste total de una solución local con alternativas externas y con el coste del procedimiento actual.

### 7. Reasignación de la capacidad recuperada

La capacidad profesional recuperada deberá vincularse a objetivos verificables del propio servicio público. Entre los destinos prioritarios se proponen:

1. Reducir la pendencia y la antigüedad de los expedientes.
2. Aumentar el tiempo disponible para estudiar el fondo de los asuntos.
3. Mejorar la atención y la información a ciudadanos y profesionales.
4. Reforzar la revisión de expedientes complejos y vulnerables.
5. Mejorar la ejecución de resoluciones y el seguimiento de plazos.
6. Reducir horas extraordinarias y contrataciones de reprocesamiento cuando exista ahorro efectivo.
7. Formar al personal y reforzar equipos de soporte, auditoría y seguridad.

La asignación deberá acordarse con los órganos responsables y los representantes del personal, evitando que la mejora de productividad se traduzca en una intensificación incompatible con la calidad del servicio.

### 8. Método para validar el ahorro

Antes de extender el sistema se realizará un piloto con:

- Medición de tiempos por tipo de tarea y categoría profesional.
- Muestra de expedientes representativa y criterios de inclusión publicados.
- Comparación con una línea base y, cuando sea posible, con unidades de control.
- Registro de tiempo de preparación, revisión humana y corrección de errores de IA.
- Medición de falsos positivos, falsos negativos y documentos omitidos.
- Medición del tiempo total del procedimiento, no solo del tiempo de clasificación.
- Contabilización de inversión, operación, formación y mantenimiento.
- Publicación de resultados agregados y metodología reproducible.

El ahorro neto se calculará como el valor de las horas efectivamente recuperadas y de los gastos evitados, menos los costes incrementales del sistema. Se presentarán por separado el ahorro presupuestario efectivo, la capacidad profesional recuperada y las mejoras de calidad o garantía que no deban monetizarse artificialmente.

---

## ANEXO III. Criterios de evaluación y gobernanza de IA local

### 1. Selección de tareas

Se priorizarán tareas repetitivas, delimitadas, de alto volumen y con resultados contrastables. La automatización se justificará por la reducción demostrable de trabajo y por la mejora de calidad, no por la mera disponibilidad de un modelo.

### 2. Modelos proporcionados

No se presupone el uso de un único modelo de gran tamaño. La arquitectura podrá combinar herramientas deterministas y modelos especializados de menor coste para OCR, clasificación, extracción y recuperación documental, reservando modelos lingüísticos más capaces para tareas complejas de asistencia.

La selección deberá atender a precisión por tarea, tasa de error, latencia, consumo, requisitos de hardware, mantenimiento, licencias, soporte lingüístico y posibilidad de evaluación independiente.

### 3. Repositorios documentales y recuperación

La recuperación de normativa y jurisprudencia deberá operar sobre repositorios autorizados, con identificación de la fuente, fecha, versión y estado de vigencia. Los resúmenes generados no sustituirán el acceso a la fuente original.

### 4. Evaluación y control de errores

Cada sistema deberá evaluarse con conjuntos de prueba representativos, incluidos documentos escaneados de baja calidad, formatos heterogéneos, errores de OCR, contradicciones, lenguaje administrativo y casos límite.

Se medirá la precisión por categoría de tarea y se documentarán los errores conocidos. Ningún resultado de IA deberá presentarse como comprobación criptográfica o como hecho cierto.

### 5. Independencia y portabilidad

La institución deberá conservar la capacidad de cambiar de modelo o proveedor, exportar los registros, reproducir verificaciones deterministas y mantener el acceso a los documentos originales. Los contratos no podrán impedir auditorías legalmente procedentes ni crear dependencias que comprometan la continuidad del servicio.

---

## Disposiciones de aplicación propuestas

**Primera. Desarrollo técnico.** Las especificaciones de interoperabilidad, formatos de registro, perfiles de firma y procedimientos de verificación se desarrollarán mediante estándares abiertos y documentación pública, sin perjuicio de la información cuya reserva resulte legalmente necesaria.

**Segunda. Evaluación de impacto.** Antes de cada despliegue se evaluarán los riesgos jurídicos, operativos, de seguridad, protección de datos y derechos fundamentales, con participación de los responsables competentes.

**Tercera. Auditoría.** Los sistemas y procedimientos serán objeto de auditorías periódicas, independientes y proporcionales a su impacto.

**Cuarta. Formación.** Se establecerán programas de formación para personal jurídico, administrativo y técnico, incluyendo límites de la verificación criptográfica, funcionamiento de modelos de IA, detección de errores y revisión de fuentes.

**Quinta. Revisión periódica.** El marco será revisado a la luz de los resultados de los pilotos, la evolución normativa y las evaluaciones de impacto.

---

## Referencias normativas y técnicas para su desarrollo

La propuesta deberá contrastarse, en su desarrollo jurídico definitivo, con la normativa vigente y sus modificaciones, especialmente:

- Constitución Española, en particular los principios de actuación de la Administración y las garantías jurisdiccionales.
- Ley 39/2015, del Procedimiento Administrativo Común de las Administraciones Públicas.
- Ley 40/2015, de Régimen Jurídico del Sector Público.
- Ley 18/2011, reguladora del uso de las tecnologías de la información y la comunicación en la Administración de Justicia, en lo que permanezca vigente y resulte aplicable.
- Ley Orgánica 6/1985, del Poder Judicial, y legislación procesal correspondiente.
- Reglamento (UE) 2016/679, General de Protección de Datos, y Ley Orgánica 3/2018.
- Reglamento (UE) 2024/1689, por el que se establecen normas armonizadas en materia de inteligencia artificial, conforme a su calendario de aplicación.
- Reglamento (UE) 910/2014 (eIDAS), modificado por el Reglamento (UE) 2024/1183.
- Esquema Nacional de Seguridad y Esquema Nacional de Interoperabilidad, en sus versiones vigentes.
- Normas técnicas aplicables a firmas electrónicas, sellado de tiempo, preservación digital, gestión de registros y seguridad de la información.

La enumeración anterior identifica un marco de contraste y no constituye una declaración de compatibilidad automática. La redacción normativa definitiva deberá someterse a revisión jurídica especializada, análisis competencial y evaluación de impacto presupuestario.

---

## Conclusión

La finalidad de esta propuesta no es sustituir el criterio de jueces, magistrados, fiscales, letrados, funcionarios ni profesionales de la Administración. Es evitar que una parte desproporcionada de su tiempo se consuma en reconstruir manualmente información que podría llegar ordenada, documentada y técnicamente verificable.

La verificación determinista debe comprobar aquello que puede comprobarse. La inteligencia artificial local debe asistir allí donde exista trabajo documental repetitivo y contrastable. La persona competente debe conservar la responsabilidad de interpretar, valorar y decidir.

La modernización no se medirá por el número de sistemas instalados ni por la cantidad de documentos procesados, sino por la reducción demostrada de trabajo improductivo, la mejora de la calidad del expediente, la protección efectiva de los derechos y la capacidad del servicio público para dedicar más recursos a resolver los asuntos que tiene encomendados.
