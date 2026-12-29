# Análisis de rotación de personal en Power BI

Dashboard descriptivo de recursos humanos para estudiar cómo se distribuyen las bajas por departamento, salario, edad, género, experiencia, rol y satisfacción laboral. El proyecto conserva la fuente, el archivo de Power BI y una captura del resultado para facilitar su revisión.

## Resultados del dashboard

- **1,417 empleados** analizados: 1,186 activos y 231 bajas.
- **16.3 % de rotación** sobre la población mostrada.
- **Administración concentra 84 bajas (36 %)**, seguida de Ventas con 52 (23 %).
- **Ventas tiene la tasa de rotación más alta: 25.1 %** (52 de 207), frente a 20.7 % en Administración (84 de 406).
- El rango salarial de **6–10 LPA registra 73 bajas**, el mayor recuento entre los rangos visibles.

## Hallazgo, entregable y limitación

- **Hallazgo:** la rotación no se distribuye de forma uniforme entre departamentos, rangos salariales y perfiles laborales.
- **Entregable:** dashboard interactivo con indicadores generales y segmentación por departamento y grupo de edad.
- **Limitación:** las asociaciones observadas son descriptivas. No demuestran causalidad ni cuantifican impacto empresarial.

## Flujo analítico

```text
HR_Analytics-4.csv
        ↓
Power Query: tipado, limpieza y preparación
        ↓
Modelo de datos y medidas DAX
        ↓
Indicadores, segmentadores y visualizaciones
```

Los indicadores principales siguen estas definiciones conceptuales:

```text
Empleados activos = empleados con Attrition = "No"
Bajas              = empleados con Attrition = "Yes"
Tasa de rotación   = bajas / total de empleados
```

## Archivos

| Archivo | Contenido |
| --- | --- |
| `Proyecto Portafolio Power BI - Randy.pbix` | Consultas, modelo, medidas y dashboard interactivo. |
| `HR_Analytics-4.csv` | Fuente tabular del proyecto. |
| `Dashboard portafolio - Randy Medina.png` | Captura verificable del estado publicado. |

## Revisión y uso

1. Abrir el archivo `.pbix` en Power BI Desktop.
2. Revisar en Power Query los pasos de transformación antes de actualizar la fuente.
3. Confirmar que los tipos de datos y las categorías coinciden con los del CSV.
4. Actualizar el modelo y contrastar los indicadores con la captura incluida.

Power BI Desktop permite abrir el proyecto sin Power BI Pro. La publicación web del portafolio utiliza una captura y no depende de Power BI Service.

## Alcance

Caso de portafolio con datos de una empresa farmacéutica en India. El dashboard ayuda a explorar patrones y formular preguntas; no es un modelo de riesgo individual ni una evaluación de desempeño. Antes de usarlo con datos reales deben revisarse calidad, cobertura, privacidad y definiciones operativas.
