tempfile people
clear
input person_id str3 person_name department_id
1 "Ada" 10
2 "Ben" 20
end
save `people'

clear
input department_id str5 department_name
10 "Eng"
20 "Ops"
30 "Legal"
end
merge 1:m department_id using `people', keep(master match) nogenerate
sort department_id person_id
list department_name person_name, noobs
