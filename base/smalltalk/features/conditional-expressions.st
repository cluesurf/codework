Object subclass: Weather [
    Weather class >> classify: temperature [
        | tier |
        tier := temperature >= 30
            ifTrue: [ 'hot' ]
            ifFalse: [
                temperature >= 15
                    ifTrue: [ 'mild' ]
                    ifFalse: [ 'cold' ]
            ].
        ^tier
    ]
]

Eval [
    Transcript show: (Weather classify: 32); cr.
    Transcript show: (Weather classify: 20); cr.
    Transcript show: (Weather classify: 5); cr.
]
