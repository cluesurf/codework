Object subclass: LibC [
    LibC class >> abs: value [
        <cCall: 'abs' returning: #int args: #(#int)>
    ]
]

Eval [
    Transcript show: (LibC abs: -42) printString; cr.
    Transcript show: (LibC abs: 17) printString; cr.
]
