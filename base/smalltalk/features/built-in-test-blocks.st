Eval [
    PackageLoader fileInPackage: 'SUnit'.
]

Object subclass: Adder [
    Adder class >> add: first to: second [
        ^first + second
    ]
]

TestCase subclass: AdderTest [
    testAddsIntegers [
        self assert: (Adder add: 2 to: 3) = 5.
    ]
]

Eval [
    | result |
    result := AdderTest buildSuite run.
    Transcript show: result printString; cr.
]
