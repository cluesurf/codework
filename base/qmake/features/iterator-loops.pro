words = ant bear cat
totalLength = 0

for(word, words) {
    totalLength = $$num_add($$totalLength, $$str_size($$word))
}

message("totalLength = $$totalLength")
