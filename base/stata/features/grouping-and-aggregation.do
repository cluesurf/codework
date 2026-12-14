clear
input str3 department salary
"Eng" 100
"Eng" 140
"Ops" 90
"Ops" 110
end

collapse (count) headcount=salary (sum) total_salary=salary, by(department)
keep if total_salary > 200
list department headcount total_salary, noobs
