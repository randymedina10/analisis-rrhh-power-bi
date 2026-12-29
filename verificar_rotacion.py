"""Reproduce las cifras del dashboard a partir del CSV, sin Power BI ni dependencias.

Uso: python verificar_rotacion.py
"""
import csv
from collections import Counter
from pathlib import Path

RUTA = Path(__file__).resolve().parent / "HR_Analytics-4.csv"

with RUTA.open(encoding="utf-8-sig", newline="") as archivo:
    filas = [{k.strip(): v.strip() for k, v in f.items()} for f in csv.DictReader(archivo)]

# Una fila por empleado: primera aparición de cada EmpID.
empleados = {}
for fila in filas:
    empleados.setdefault(fila["EmpID"], fila)

# La baja y el departamento no cambian entre las filas repetidas de un empleado,
# así que la tasa no depende de cuál se conserve.
for fila in filas:
    base = empleados[fila["EmpID"]]
    assert (fila["Attrition"], fila["Department"]) == (base["Attrition"], base["Department"])

total = Counter(e["Department"] for e in empleados.values())
bajas = Counter(e["Department"] for e in empleados.values() if e["Attrition"] == "Yes")
sin_gerente = sum(f["YearsWithCurrManager"] == "" for f in filas)

print(f"Filas en el CSV:                    {len(filas):>6,}")
print(f"Empleados distintos (EmpID):        {len(empleados):>6,}")
print(f"Filas sin YearsWithCurrManager:     {sin_gerente:>6,}")
print(f"Bajas:                              {sum(bajas.values()):>6,}")
print(f"Tasa de rotación:                   {sum(bajas.values()) / len(empleados):>6.1%}\n")
print(f"{'Departamento':<18}{'Empleados':>10}{'Bajas':>8}{'Tasa':>8}")
for depto in sorted(total, key=lambda d: bajas[d] / total[d], reverse=True):
    print(f"{depto:<18}{total[depto]:>10,}{bajas[depto]:>8,}{bajas[depto] / total[depto]:>8.1%}")
