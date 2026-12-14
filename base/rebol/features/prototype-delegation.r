REBOL [Title: "Prototype Delegation"]

vehicle: make object! [
    wheels: 4
    describe: does [rejoin [wheels " wheels"]]
]

bike: make vehicle [wheels: 2]
print reduce [vehicle/describe bike/describe]
