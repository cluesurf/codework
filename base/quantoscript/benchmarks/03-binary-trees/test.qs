from "code.qs" import run_binary_trees

arguments = args()
requested_depth = 14
if len(arguments) >= 1 {
    requested_depth = int(arguments[1])
}

lines = run_binary_trees(requested_depth)
index = 1
while index <= len(lines) {
    print(lines[index])
    index = index + 1
}
