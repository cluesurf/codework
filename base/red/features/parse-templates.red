Red []

record: "Ada:Lovelace:1815"
parse record [
    copy first to ":" skip
    copy last to ":" skip
    copy year to end
]

print [first last year]  ; Ada Lovelace 1815
