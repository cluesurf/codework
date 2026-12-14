from "code.qs" import count_word_frequencies

arguments = args()
input_path = arguments[1]
top_count = 10
if len(arguments) >= 2 {
    top_count = int(arguments[2])
}

content = read_file(input_path)
summary = count_word_frequencies(content, top_count)
entries = summary["entries"]

index = 1
while index <= len(entries) {
    entry = entries[index]
    print(entry["word"] + " " + str(entry["count"]))
    index = index + 1
}
print("total " + str(summary["total"]) + " unique " + str(summary["unique"]))
