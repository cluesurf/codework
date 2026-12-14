employees:+`name`dept`salary!(("Ada";"Cam";"Ben"); ("Eng";"Eng";"Ops"); 140 110 95)

/ Compute RANK() OVER (PARTITION BY dept ORDER BY salary DESC) per row.
rankPartition:{[sals]
  sorted:sals@>sals
  1+sorted?sals}

groups:=employees[`dept]
ranks:(#employees[`name])#0
partitions:.groups
index:0
while[index<#partitions;
  rows:partitions index
  ranks[rows]:rankPartition[employees[`salary]@rows]
  index+:1]

ranked:+`name`dept`salary`rank!(employees[`name]; employees[`dept]; employees[`salary]; ranks)
ranked
