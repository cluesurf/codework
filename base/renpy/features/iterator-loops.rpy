init python:
    def total_word_length(words):
        total = 0
        for word in words:
            total += len(word)
        return total

label start:
    $ words = ["ant", "bear", "cat"]
    $ length_sum = total_word_length(words)
    "Total characters: [length_sum]"
    return
