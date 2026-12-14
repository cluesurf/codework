from "code.qs" import multiply_matrices, format_fixed6

func split_whitespace(text) {
    tokens = []
    current = ""
    index = 1
    length = len(text)
    while index <= length {
        ch = text[index]
        if ch == " " || ch == "\n" || ch == "\r" || ch == "\t" {
            if len(current) > 0 {
                tokens.append(current)
                current = ""
            }
        } else {
            current = current + ch
        }
        index = index + 1
    }
    if len(current) > 0 {
        tokens.append(current)
    }
    return tokens
}

arguments = args()
content = read_file(arguments[1])
tokens = split_whitespace(content)

size = int(tokens[1])
cell_count = size * size
matrix_a = []
matrix_b = []

index = 1
while index <= cell_count {
    matrix_a.append(float(tokens[1 + index]))
    index = index + 1
}

index = 1
while index <= cell_count {
    matrix_b.append(float(tokens[1 + cell_count + index]))
    index = index + 1
}

summary = multiply_matrices(size, matrix_a, matrix_b)
print("size " + str(summary["size"]))
print("trace " + format_fixed6(summary["trace"]))
print("sum " + format_fixed6(summary["sum"]))
print(
    "corners "
    + format_fixed6(summary["first"])
    + " "
    + format_fixed6(summary["middle"])
    + " "
    + format_fixed6(summary["last"])
)
