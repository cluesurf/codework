Object subclass: Worker [
    compute: value [
        ^value * 10
    ]
]

Object subclass: Proxy [
    | target |

    Proxy class >> target: aWorker [
        ^self new initTarget: aWorker
    ]

    initTarget: aWorker [
        target := aWorker.
    ]

    doesNotUnderstand: aMessage [
        ^target perform: aMessage selector withArguments: aMessage arguments
    ]
]

Eval [
    | proxy |
    proxy := Proxy target: Worker new.
    Transcript show: (proxy compute: 4) printString; cr.
]
