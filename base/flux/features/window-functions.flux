import "array"

employees = array.from(rows: [
    { name: "Ada", department: "Eng", salary: 140 },
    { name: "Cam", department: "Eng", salary: 110 },
    { name: "Ben", department: "Ops", salary: 95 },
])

employees
    |> group(columns: ["department"])
    |> sort(columns: ["salary"], desc: true)
    |> stateCount(fn: (r) => true, column: "rank")
    |> yield(name: "ranked")
