import "array"
import "date"

landing = 1969-07-20T00:00:00Z

array.from(rows: [
    {
        year: date.year(t: landing),
        month: date.month(t: landing),
        day: date.monthDay(t: landing),
    },
]) |> yield(name: "landing_date")
