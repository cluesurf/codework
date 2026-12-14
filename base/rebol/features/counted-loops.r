REBOL [Title: "Counted Loops"]

total: 0
for i 1 5 1 [
    total: total + (i * i)
]
print total
