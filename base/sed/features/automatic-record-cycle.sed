# Implicit record cycle accumulates each line and emits total at EOF ($)
H
${
    x
    s/^\n//
    s/[A-Za-z]* //g
    s/\n/ + /g
    s/^/grandTotal = /
    p
}
d
