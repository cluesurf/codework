REBOL [Title: "Iterator Loops"]

words: ["ant" "bear" "cat"]
total: 0
foreach word words [
    total: total + length? word
]
print total
