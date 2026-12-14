Object subclass: DynamicProxy [
    doesNotUnderstand: aMessage [
        | selectorText stream |
        selectorText := aMessage selector asString copyWithout: $:.
        stream := WriteStream on: String new.
        aMessage arguments
            do: [ :argument | stream nextPutAll: argument printString ]
            separatedBy: [ stream nextPutAll: ', ' ].
        ^'called:', selectorText, '(', stream contents, ')'
    ]
]

Eval [
    | proxy |
    proxy := DynamicProxy new.
    Transcript show: (proxy fetchUser: 42); cr.
    Transcript show: proxy ping; cr.
]
