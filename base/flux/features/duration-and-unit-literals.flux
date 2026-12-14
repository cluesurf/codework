import "array"
import "date"

epoch = 1970-01-01T00:00:00Z
partOne = date.add(d: 2m, to: epoch)
combined = date.add(d: 30s, to: partOne)
timeout = 2m30s
timeoutMs = (int(v: combined) - int(v: epoch)) / 1000000

array.from(rows: [
    { literal: string(v: timeout), milliseconds: timeoutMs },
]) |> yield(name: "timeout")
