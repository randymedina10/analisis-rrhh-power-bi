let
    // Fuente pública del repositorio: el informe se puede actualizar desde cualquier equipo.
    Origen = Csv.Document(Web.Contents("https://raw.githubusercontent.com/randymedina10/analisis-rrhh-power-bi/main/HR_Analytics-4.csv"), [Delimiter = ",", Columns = 37, Encoding = 65001, QuoteStyle = QuoteStyle.None]),
    #"Encabezados promovidos" = Table.PromoteHeaders(Origen, [PromoteAllScalars = true]),
    #"Tipo cambiado" = Table.TransformColumnTypes(#"Encabezados promovidos", {{"EmpID", type text}, {"Age", Int64.Type}, {"AgeGroup", type text}, {"Attrition", type text}, {"BusinessTravel", type text}, {"DailyRate", Int64.Type}, {"Department", type text}, {"DistanceFromHome(KM)", Int64.Type}, {"Education", Int64.Type}, {"EducationField", type text}, {"EmployeeCount", Int64.Type}, {"EmployeeNumber", Int64.Type}, {"EnvironmentSatisfaction", Int64.Type}, {"Gender", type text}, {"JobInvolvement", Int64.Type}, {"JobLevel", Int64.Type}, {"JobRole", type text}, {"JobSatisfaction", Int64.Type}, {"MaritalStatus", type text}, {"MonthlyIncome", Int64.Type}, {"SalarySlab", type text}, {"HourlyRate", type number}, {"NumCompaniesWorked", Int64.Type}, {"Over18", type text}, {"OverTime", type text}, {"SalaryHike %", Int64.Type}, {"PerformanceRating", Int64.Type}, {"RelationshipSatisfaction", Int64.Type}, {"StandardWorkingHours", Int64.Type}, {"StockOptionLevel", Int64.Type}, {"TotalExperience(Years)", Int64.Type}, {"TrainingsLastYear", Int64.Type}, {"WorkLifeBalance", Int64.Type}, {"YearsatCompany", Int64.Type}, {"YearsinCurrentRole", Int64.Type}, {"YearsSincePromotion", Int64.Type}, {"YearsWithCurrManager", Int64.Type}}, "en-US"),
    // Una fila por empleado: se conserva la primera aparición de cada EmpID.
    // No se excluyen las 61 filas sin YearsWithCurrManager, porque ese campo no interviene en la rotación.
    #"Empleados únicos" = Table.Distinct(Table.Buffer(#"Tipo cambiado"), {"EmpID"}),
    #"Valor reemplazado" = Table.ReplaceValue(#"Empleados únicos", "Travel_Rarely", "TravelRarely", Replacer.ReplaceText, {"BusinessTravel"}),
    #"Columna condicional agregada" = Table.AddColumn(#"Valor reemplazado", "AttritionCount", each if [Attrition] = "Yes" then 1 else 0)
in
    #"Columna condicional agregada"
