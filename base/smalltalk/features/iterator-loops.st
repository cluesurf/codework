Object subclass: WordStats [
    WordStats class >> totalChars: words [
        | total |
        total := 0.
        words do: [ :word |
            total := total + word size.
        ].
        ^total
    ]
]

Eval [
    Transcript show: (WordStats totalChars: #('ant' 'bear' 'cat')) printString; cr.
    Transcript show: (WordStats totalChars: #()) printString; cr.
]
