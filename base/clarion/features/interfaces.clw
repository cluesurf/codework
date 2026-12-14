  PROGRAM
  MAP
  END
Greeter INTERFACE
Greet     PROCEDURE(STRING personName),STRING
        END
FriendlyGreeter CLASS,IMPLEMENTS(Greeter)
                END
greeterRef &Greeter

  CODE
  greeterRef &= FriendlyGreeter.Greeter
  MESSAGE(greeterRef.Greet('Ada'))

FriendlyGreeter.Greeter.Greet PROCEDURE(STRING personName)
  CODE
  RETURN 'Hello, ' & CLIP(personName) & '!'
