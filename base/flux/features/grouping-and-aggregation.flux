import "array"

salaries = array.from(rows: [
    { department: "Eng", salary: 100 },
    { department: "Eng", salary: 140 },
    { department: "Ops", salary: 90 },
    { department: "Ops", salary: 110 },
])

salaries
    |> group(columns: ["department"])
    |> reduce(
        identity: { headcount: 0, totalSalary: 0 },
        fn: (r, accumulator) => ({
            headcount: accumulator.headcount + 1,
            totalSalary: accumulator.totalSalary + r.salary,
        }),
    )
    |> filter(fn: (r) => r.totalSalary > 200)
    |> yield(name: "dept_totals")
