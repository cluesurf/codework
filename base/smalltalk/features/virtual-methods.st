Object subclass: Animal [
    sound [ ^'silent' ]
]

Animal subclass: Dog [
    sound [ ^'woof' ]
]

Animal subclass: Cat [
    sound [ ^'meow' ]
]

Eval [
    | animals sounds |
    animals := Array with: Dog new with: Cat new.
    sounds := animals collect: [ :animal | animal sound ].
    Transcript show: sounds printString; cr.
]
