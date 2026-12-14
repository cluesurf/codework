people:+`id`name`deptId!(1 2 3; ("Ada";"Ben";"Cam"); 10 20 10)
departments:+`id`deptName!(10 20; ("Eng";"Ops"))

/ Inner join people with departments on deptId, ordered by person id.
idx:departments[`id]?people[`deptId]
matched:&idx<#departments[`id]
order:<people[`id]@matched
joined:+`name`dept!(people[`name]@matched@order; departments[`deptName]@idx@matched@order)
joined
