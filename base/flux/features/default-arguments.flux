import "array"

greet = (name, punctuation="!") => "Hello, ${name}${punctuation}"

array.from(rows: [
    { defaultCall: greet(name: "Ada") },
    { customCall: greet(name: "Ada", punctuation: "?") },
]) |> yield(name: "greetings")
