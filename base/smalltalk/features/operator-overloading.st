Object subclass: Vec2 [
    | x y |

    Vec2 class >> x: xCoord y: yCoord [
        ^self new initX: xCoord y: yCoord
    ]

    initX: xCoord y: yCoord [
        x := xCoord.
        y := yCoord.
    ]

    x [ ^x ]
    y [ ^y ]

    + other [
        ^Vec2 x: x + other x y: y + other y
    ]

    printString [
        ^'Vec2(', x printString, ', ', y printString, ')'
    ]
]

Eval [
    | sum |
    sum := (Vec2 x: 1 y: 2) + (Vec2 x: 3 y: 4).
    Transcript show: sum printString; cr.
]
