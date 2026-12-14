employees = table: name, department, salary
  row: "Ada", "Eng", 140
  row: "Ben", "Ops", 95
  row: "Cam", "Eng", 110
end

eng-only = sieve employees using department:
  department == "Eng"
end
sorted = order eng-only:
  salary descending
end
names = extract name from sorted end

check:
  names is [list: "Ada", "Cam"]
end
