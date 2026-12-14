REBOL [Title: "Parse Templates"]

parse "Ada:Lovelace:1815" [
    copy first to ":" skip
    copy last to ":" skip
    copy year to end
]
print reduce [first last year]
