clear
input str3 department amount
"Eng" 10
"Eng" 25
"Ops" 15
"Ops" 5
end

bysort department: gen dept_total = amount if _n == 1
by department: replace dept_total = dept_total[_n - 1] + amount if _n > 1
by department: keep if _n == _N
list department dept_total, noobs
