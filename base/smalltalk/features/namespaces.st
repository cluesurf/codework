Eval [
    Smalltalk addSubspace: #Csv.
    Smalltalk addSubspace: #Tsv.
]

Namespace current: Csv [
    Object subclass: Formatter [
        Formatter class >> format: items [
            | stream |
            stream := WriteStream on: String new.
            items do: [ :each | stream nextPutAll: each ]
                  separatedBy: [ stream nextPut: $, ].
            ^stream contents
        ]
    ]
]

Namespace current: Tsv [
    Object subclass: Formatter [
        Formatter class >> format: items [
            | stream |
            stream := WriteStream on: String new.
            items do: [ :each | stream nextPutAll: each ]
                  separatedBy: [ stream nextPut: Character tab ].
            ^stream contents
        ]
    ]
]

Eval [
    Transcript show: (Csv.Formatter format: #('a' 'b')); cr.
    Transcript show: (Tsv.Formatter format: #('a' 'b')); cr.
]
