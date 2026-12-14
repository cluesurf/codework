Object subclass: Rectangle [
    | width height area |

    Rectangle class >> width: aWidth height: aHeight [
        (aWidth <= 0 or: [ aHeight <= 0 ]) ifTrue: [
            Error signal: 'Rectangle dimensions must be positive'.
        ].
        ^self new initWidth: aWidth height: aHeight
    ]

    initWidth: aWidth height: aHeight [
        width := aWidth.
        height := aHeight.
        area := aWidth * aHeight.
    ]

    width [ ^width ]
    height [ ^height ]
    area [ ^area ]
]

Eval [
    | valid |
    valid := Rectangle width: 3 height: 6.
    Transcript show: valid area printString; cr.
    [ Rectangle width: -1 height: 4 ]
        on: Error
        do: [ :failure | Transcript show: failure messageText; cr ].
]
