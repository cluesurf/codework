import "array"
import "strings"

greeting = "Hello, \"world\"\n"

array.from(rows: [
    {
        text: greeting,
        length: strings.strlen(v: greeting),
        endsWithNewline: strings.hasSuffix(v: greeting, suffix: "\n"),
    },
]) |> yield(name: "greeting")
