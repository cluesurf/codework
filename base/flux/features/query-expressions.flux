import "array"

employees = array.from(rows: [
    { name: "Ada", department: "Eng", salary: 140 },
    { name: "Ben", department: "Ops", salary: 95 },
    { name: "Cam", department: "Eng", salary: 110 },
])

employees
    |> filter(fn: (r) => r.department == "Eng")
    |> sort(columns: ["salary"], desc: true)
    |> keep(columns: ["name"])
    |> yield(name: "eng_names")
