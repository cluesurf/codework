/* Non-FINAL methods dispatch dynamically based on the runtime instance class */
CLASS Animal:
    METHOD PUBLIC CHARACTER Sound ():
        RETURN "quiet".
    END METHOD.
END CLASS.

CLASS Dog INHERITS Animal:
    METHOD PUBLIC OVERRIDE CHARACTER Sound ():
        RETURN "woof".
    END METHOD.
END CLASS.

CLASS Cat INHERITS Animal:
    METHOD PUBLIC OVERRIDE CHARACTER Sound ():
        RETURN "meow".
    END METHOD.
END CLASS.

DEFINE VARIABLE animals AS Animal EXTENT 2 NO-UNDO.
DEFINE VARIABLE idx     AS INTEGER NO-UNDO.
animals[1] = NEW Dog().
animals[2] = NEW Cat().
DO idx = 1 TO 2:
    PUT UNFORMATTED animals[idx]:Sound() SKIP. /* woof, meow */
END.
