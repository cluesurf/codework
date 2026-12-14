import "array"

formatStatus = (name, unreadCount) =>
    "Hello, ${name} (${string(v: unreadCount)} unread)"

array.from(rows: [
    { status: formatStatus(name: "Ada", unreadCount: 3) },
]) |> yield(name: "status")
