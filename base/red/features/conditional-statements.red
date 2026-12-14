Red []

record-sign: func [n log] [
    either n > 0 [
        append log "pos"
    ] [
        either n = 0 [
            append log "zero"
        ] [
            append log "neg"
        ]
    ]
]

entries: copy []
record-sign 5 entries
record-sign 0 entries
record-sign -3 entries
probe entries  ; ["pos" "zero" "neg"]
