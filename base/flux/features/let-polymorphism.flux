import "array"

polyDemo = () => {
    id = (x) => x
    num = id(x: 42)
    label = id(x: "ok")
    return { num: num, label: label }
}

array.from(rows: [polyDemo()]) |> yield(name: "let_poly")
