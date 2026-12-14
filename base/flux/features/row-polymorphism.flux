import "array"

// Accepts any record with a name field and preserves all unmentioned row fields.
addBadge = (record) => ({ record with badge: "vip" })

updated = addBadge(record: { name: "Ada", age: 36 })

array.from(rows: [updated]) |> yield(name: "row_poly")
