REBOL [Title: "Homoiconic Forms"]

form: [add 2 3]
print first form
poke form 1 'multiply
print do form
