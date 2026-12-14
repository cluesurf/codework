Dim words, word, total
words = Array("ant", "bear", "cat")
total = 0
For Each word In words
    total = total + Len(word)
Next
WScript.Echo total ' Prints 10
