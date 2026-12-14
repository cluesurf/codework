from "code.qs" import evaluate_line

arguments = args()
content = read_file(arguments[1])
lines = content.split("\n")

index = 1
while index <= len(lines) {
    trimmed = lines[index].trimStart().trimEnd()
    if len(trimmed) > 0 && !trimmed.startsWith("#") {
        print(evaluate_line(trimmed))
    }
    index = index + 1
}
