REBOL [Title: "Character Literals"]

letter: #"A"
omega: #"^(03A9)"
print reduce [type? letter to-integer letter to-integer omega]
