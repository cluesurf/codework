Object subclass: Geometry [
    Geometry class >> circleArea: radius [
        ^3.141592653589793 * radius * radius
    ]
]

Eval [
    | area inf nanValue |
    area := Geometry circleArea: 2.5.
    inf := FloatD infinity.
    nanValue := FloatD nan.
    Transcript show: area printString; cr.
    Transcript show: inf printString; cr.
    Transcript show: (nanValue ~= nanValue) printString; cr.
]
