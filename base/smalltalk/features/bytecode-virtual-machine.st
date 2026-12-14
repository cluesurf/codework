Object subclass: Greeter [
    Greeter class >> compileGreeting [
        self compile: 'hello ^''Hello, Ada!'''.
        ^self >> #hello
    ]
]

Eval [
    | compiledMethod |
    compiledMethod := Greeter compileGreeting.
    Transcript show: 'bytecodes: ', compiledMethod bytecodes size printString; cr.
    Transcript show: Greeter new hello; cr.
]
