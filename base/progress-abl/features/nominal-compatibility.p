/* OOABL checks class compatibility strictly by declared class name, not field shape */
CLASS Account:
    DEFINE PUBLIC PROPERTY Id AS INTEGER NO-UNDO GET. PRIVATE SET.
    CONSTRUCTOR PUBLIC Account (INPUT idVal AS INTEGER):
        Id = idVal.
    END CONSTRUCTOR.
END CLASS.

CLASS Customer:
    DEFINE PUBLIC PROPERTY Id AS INTEGER NO-UNDO GET. PRIVATE SET.
    CONSTRUCTOR PUBLIC Customer (INPUT idVal AS INTEGER):
        Id = idVal.
    END CONSTRUCTOR.
END CLASS.

FUNCTION closeAccount RETURNS CHARACTER (INPUT acc AS Account):
    RETURN "closed-" + STRING(acc:Id).
END FUNCTION.

DEFINE VARIABLE acc AS Account NO-UNDO.
acc = NEW Account(1).
PUT UNFORMATTED closeAccount(acc) SKIP. /* closed-1; Customer rejected at compile time */
