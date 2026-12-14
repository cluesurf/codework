totalChars := method(words,
    total := 0
    words foreach(word,
        total = total + word size
    )
    total
)

totalChars(list("ant", "bear", "cat")) println // 10
totalChars(list()) println                     // 0
