Eval [
    | results total |
    results := SharedQueue new.
    [ results nextPut: 6 * 7 ] fork.
    [ results nextPut: 3 * 5 ] fork.
    total := results next + results next.
    Transcript show: total printString; cr.
]
