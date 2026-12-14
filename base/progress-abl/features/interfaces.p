/* Interfaces declare contracts satisfied by implementing classes */
INTERFACE Greeter:
    METHOD PUBLIC CHARACTER Greet (INPUT personName AS CHARACTER).
END INTERFACE.

CLASS FriendlyGreeter IMPLEMENTS Greeter:
    METHOD PUBLIC CHARACTER Greet (INPUT personName AS CHARACTER):
        RETURN "Hello, " + personName + "!".
    END METHOD.
END CLASS.

DEFINE VARIABLE greeter AS Greeter NO-UNDO.
greeter = NEW FriendlyGreeter().
PUT UNFORMATTED greeter:Greet("Ada") SKIP. /* Hello, Ada! */
