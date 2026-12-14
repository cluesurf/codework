/* FINAL methods cannot be overridden by subclasses */
CLASS TokenIssuer:
    METHOD PUBLIC FINAL CHARACTER Algorithm ():
        RETURN "SHA-256".
    END METHOD.

    METHOD PUBLIC CHARACTER Label ():
        RETURN "base-issuer".
    END METHOD.
END CLASS.

CLASS CustomIssuer INHERITS TokenIssuer:
    METHOD PUBLIC OVERRIDE CHARACTER Label ():
        RETURN "custom-issuer".
    END METHOD.
    /* Overriding Algorithm() here is rejected at compile time because it is FINAL */
END CLASS.

DEFINE VARIABLE issuer AS CustomIssuer NO-UNDO.
issuer = NEW CustomIssuer().
PUT UNFORMATTED issuer:Algorithm() " " issuer:Label() SKIP. /* SHA-256 custom-issuer */
