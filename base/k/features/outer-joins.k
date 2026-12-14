departments:+`id`deptName!(10 20 30; ("Eng";"Ops";"Legal"))
people:+`id`name`deptId!(1 2; ("Ada";"Ben"); 10 20)

/ Left outer join preserves unmatched departments with generic null (::).
idx:people[`deptId]?departments[`id]
peopleCount:#people[`id]
matchedNames:{[names;limit;pos] $[pos<limit; names pos; (::)]}[people[`name];peopleCount]'idx
leftJoined:+`department`employee!(departments[`deptName]; matchedNames)
leftJoined
