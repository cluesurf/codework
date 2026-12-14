REBOL [Title: "Object Literals"]

user: make object! [
    name: "Ada"
    role: "admin"
    greet: does [rejoin ["Hello, " name]]
]

print user/greet
