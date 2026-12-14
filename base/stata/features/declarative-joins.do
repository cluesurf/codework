tempfile departments
clear
input department_id str3 department_name
10 "Eng"
20 "Ops"
end
save `departments'

clear
input person_id str3 person_name department_id
1 "Ada" 10
2 "Ben" 20
3 "Cam" 10
end
merge m:1 department_id using `departments', keep(match) nogenerate
sort person_id
list person_name department_name, noobs
