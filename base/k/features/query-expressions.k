employees:+`name`dept`salary!(("Ada";"Ben";"Cam"); ("Eng";"Ops";"Eng"); 140 95 110)

/ Filter dept = "Eng", order by salary descending, and project name.
engRows:&{x~"Eng"}'employees[`dept]
orderedRows:engRows@>employees[`salary]@engRows
selectedNames:employees[`name]@orderedRows
selectedNames   / ("Ada";"Cam")
