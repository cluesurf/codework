Red []

vehicle: object [
    wheels: 4
    describe: does [rejoin [wheels " wheels"]]
]

bike: make vehicle [
    wheels: 2
]

print vehicle/describe  ; 4 wheels
print bike/describe     ; 2 wheels
