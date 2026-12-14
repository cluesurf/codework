import "array"
import "join"

sales = array.from(rows: [
    { day: 1, amount: 10 },
    { day: 2, amount: 20 },
    { day: 3, amount: 30 },
    { day: 4, amount: 40 },
])
prevSales = sales |> map(fn: (r) => ({ day: r.day + 1, prev: r.amount }))

join.left(
    left: sales,
    right: prevSales,
    on: (l, r) => l.day == r.day,
    as: (l, r) => ({
        day: l.day,
        trailingSum: l.amount + (if exists r.prev then r.prev else 0),
    }),
)
    |> yield(name: "trailing_2row")
