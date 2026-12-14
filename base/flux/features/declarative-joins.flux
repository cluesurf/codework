import "array"
import "join"

people = array.from(rows: [
    { id: 1, name: "Ada", departmentId: 10 },
    { id: 2, name: "Ben", departmentId: 20 },
    { id: 3, name: "Cam", departmentId: 10 },
])
departments = array.from(rows: [
    { id: 10, name: "Eng" },
    { id: 20, name: "Ops" },
])

join.inner(
    left: people,
    right: departments,
    on: (l, r) => l.departmentId == r.id,
    as: (l, r) => ({ id: l.id, person: l.name, department: r.name }),
)
    |> sort(columns: ["id"])
    |> yield(name: "joined")
