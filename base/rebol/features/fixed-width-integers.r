REBOL [Title: "Fixed Width Integers"]

; REBOL 3 integer! values are signed 64-bit (8 bytes); binary! encodes exact byte widths
small: #{7F}
port: #{FFFF}
counter: 1000000000000
print reduce [length? small length? port 8 to-integer small to-integer port counter]
