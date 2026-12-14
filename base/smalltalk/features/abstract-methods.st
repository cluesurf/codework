Object subclass: Shape [
    area [
        self subclassResponsibility
    ]

    summary [
        ^'area=', self area printString
    ]
]

Shape subclass: Rectangle [
    | width height |

    Rectangle class >> width: aWidth height: aHeight [
        ^self new initWidth: aWidth height: aHeight
    ]

    initWidth: aWidth height: aHeight [
        width := aWidth.
        height := aHeight.
    ]

    area [
        ^width * height
    ]
]

Eval [
    | rect |
    rect := Rectangle width: 4.0 height: 5.0.
    Transcript show: rect summary; cr.
]
