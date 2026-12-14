Red []

circle-area: func [radius [float!] return: [float!]] [
    3.141592653589793 * radius * radius
]

area: circle-area 2.5
pos-inf: 1.#INF
nan-val: 1.#NaN

print area                 ; 19.634954084936208
print [pos-inf nan-val]    ; 1.#INF 1.#NaN
print nan-val <> nan-val   ; true
