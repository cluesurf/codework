clear
input str3 name str3 department salary
"Ada" "Eng" 140
"Cam" "Eng" 110
"Ben" "Ops" 95
end

gsort department -salary
by department: gen rank = _n
list name department salary rank, noobs
