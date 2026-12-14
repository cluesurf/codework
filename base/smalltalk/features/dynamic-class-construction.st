Eval [
    | greeterClass instance |
    greeterClass := Object
        subclass: #DynamicGreeter
        instanceVariableNames: 'name'
        classVariableNames: ''
        poolDictionaries: ''
        category: 'Dynamic'.
    greeterClass compile: 'name: aName name := aName'.
    greeterClass compile: 'greet ^''hi from '', name'.

    instance := greeterClass new name: 'Ada'; yourself.
    Transcript show: instance greet; cr.
    Transcript show: greeterClass name asString; cr.
]
