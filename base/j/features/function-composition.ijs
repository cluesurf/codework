NB. Atop (@:) composes two verbs so the right verb runs first on the input.
increment =: >:
square =: *:
square_after_increment =: square @: increment

result =: square_after_increment 4   NB. 25
ok =: result = 25
