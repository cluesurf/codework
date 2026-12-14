Red []

user: object [
    name: "Ada"
    role: "admin"
    greet: does [rejoin ["Hello, " name]]
]

print user/greet  ; Hello, Ada
