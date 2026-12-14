import "array"

base = 10
addBase = (x) => x + base

caller = () => {
    base = 100
    return addBase(x: 5)
}

array.from(rows: [{ result: caller() }]) |> yield(name: "lexical")
