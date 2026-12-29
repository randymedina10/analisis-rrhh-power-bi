# Análisis de rotación de personal en Power BI

Dashboard descriptivo de recursos humanos para estudiar cómo se distribuyen las bajas por departamento, salario, edad, género, experiencia, rol y satisfacción laboral. El proyecto conserva la fuente, el archivo de Power BI y una captura del resultado para facilitar su revisión.

## Resultados del dashboard

La unidad de análisis es el **empleado**: una fila por `EmpID`.

- **1,464 empleados**: 1,229 activos y 235 bajas.
- **16.1 % de rotación** (235 de 1,464).
- **Ventas tiene la tasa más alta: 24.6 %** (52 de 211). Le siguen Recursos Humanos con 23.1 % (9 de 39) y Administración con 20.8 % (87 de 419).
- **Administración acumula más bajas**: 87 de 235 (37 %), porque es un departamento más grande.
- El rango salarial de **6–10 LPA registra 73 bajas**, el mayor recuento entre los rangos.

| Departamento | Empleados | Bajas | Tasa |
| --- | ---: | ---: | ---: |
| Ventas (Sales) | 211 | 52 | 24.6 % |
| Recursos Humanos | 39 | 9 | 23.1 % |
| Administración | 419 | 87 | 20.8 % |
| TI (IT) | 166 | 29 | 17.5 % |
| Marketing | 67 | 10 | 14.9 % |
| Finanzas | 24 | 3 | 12.5 % |
| Operaciones | 538 | 45 | 8.4 % |

`python verificar_rotacion.py` reproduce estas cifras desde el CSV, sin Power BI.

## Unidad, duplicados y corrección de la primera versión

El CSV tiene 1,480 filas y 1,464 empleados distintos (`EmpID` y `EmployeeNumber` se corresponden uno a uno).

- **Filas repetidas:** 16 empleados aparecen dos veces. En 2 casos la fila es idéntica; en 14 cambia el salario, la tarifa por hora o los años con el gerente. La baja y el departamento nunca cambian, así que la tasa no depende de la fila conservada. Se conserva la primera.
- **Filas excluidas por error:** la versión anterior ordenaba por `YearsWithCurrManager` y omitía las primeras 61 filas. Eran exactamente las 61 filas con ese campo vacío. El campo no interviene en la rotación, por lo que no había motivo para excluir a esas 61 personas (8 de ellas, bajas).
- **Efecto:** la versión anterior mostraba 1,417 filas como si fueran empleados y una tasa de 16.3 %. La corregida muestra 1,464 empleados y 16.1 %. El orden de los departamentos no cambia.
- **Etiqueta corregida:** la tarjeta «Avg Experience» mostraba los años en la empresa. Ahora se llama «Avg Tenure (yrs)».

## Hallazgo, entregable y limitación

- **Hallazgo:** Administración concentra más bajas, pero la probabilidad observada de baja es mayor en Ventas. Mirar solo el recuento lleva a otra conclusión.
- **Entregable:** dashboard interactivo con indicadores generales y segmentación por departamento y grupo de edad.
- **Limitación:** las asociaciones son descriptivas y no demuestran causalidad. En 7 empleados repetidos el rango salarial difiere entre filas, así que los recuentos por salario pueden variar ligeramente según la fila conservada. Recursos Humanos y Finanzas son grupos pequeños.

## Flujo analítico

```text
HR_Analytics-4.csv
        ↓
Power Query: tipado y una fila por EmpID
        ↓
Modelo de datos y medidas DAX
        ↓
Indicadores, segmentadores y visualizaciones
```

Los indicadores principales siguen estas definiciones conceptuales:

```text
Empleados activos = empleados distintos con Attrition = "No"
Bajas              = empleados distintos con Attrition = "Yes"
Tasa de rotación   = bajas / total de empleados distintos
```

## Archivos

| Archivo | Contenido |
| --- | --- |
| `Proyecto Portafolio Power BI - Randy.pbix` | Consultas, modelo, medidas y dashboard interactivo. |
| `HR_Analytics-4.csv` | Fuente tabular del proyecto. |
| `consulta-power-query.m` | Consulta de preparación usada en el informe. |
| `verificar_rotacion.py` | Cálculo independiente de las cifras publicadas. |
| `Dashboard portafolio - Randy Medina.png` | Captura del dashboard sin filtros. |

## Revisión y uso

1. Abrir el archivo `.pbix` en Power BI Desktop.
2. Revisar en Power Query los pasos de transformación antes de actualizar la fuente.
3. Confirmar que los tipos de datos y las categorías coinciden con los del CSV.
4. Actualizar el modelo y contrastar los indicadores con la captura incluida. El informe lee el CSV público de este repositorio, con acceso anónimo.

Power BI Desktop permite abrir el proyecto sin Power BI Pro. La publicación web del portafolio utiliza una captura y no depende de Power BI Service.

## Alcance

Caso de portafolio con datos de una empresa farmacéutica en India. El dashboard ayuda a explorar patrones y formular preguntas; no es un modelo de riesgo individual ni una evaluación de desempeño. Antes de usarlo con datos reales deben revisarse calidad, cobertura, privacidad y definiciones operativas.
