departments:("Eng";"Eng";"Ops";"Ops")
salaries:100 140 90 110

groups:=departments
keys:!groups
headcounts:#'.groups
totals:+/'salaries'.groups

/ HAVING filter: retain only groups with totalSalary > 200.
keep:&totals>200
summary:+`department`headcount`totalSalary!(keys@keep; headcounts@keep; totals@keep)
summary
