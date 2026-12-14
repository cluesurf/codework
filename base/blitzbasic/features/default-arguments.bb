Function Greet$(name$, punctuation$ = "!")
    Return "Hello, " + name$ + punctuation$
End Function

Print Greet$("Ada")
Print Greet$("Ada", "?")
