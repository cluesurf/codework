REBOL [Title: "Conditional Statements"]

record-sign: func [n log] [
    case [
        n > 0 [append log "pos"]
        n = 0 [append log "zero"]
        true [append log "neg"]
    ]
]

entries: copy []
record-sign -5 entries
print entries
