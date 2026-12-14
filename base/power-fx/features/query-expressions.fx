// Integrated declarative query over tabular data: filter, sort, and project
employees = Table(
    { name: "Ada", department: "Eng", salary: 140 },
    { name: "Ben", department: "Ops", salary: 95 },
    { name: "Cam", department: "Eng", salary: 110 }
);

engineeringNames =
    ForAll(
        Sort(
            Filter(employees, department = "Eng"),
            salary,
            SortOrder.Descending
        ),
        name
    ); // ["Ada", "Cam"]
