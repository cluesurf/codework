/* PRIVATE variables are accessible only inside their declaring class */
CLASS SecretCounter:
    DEFINE PRIVATE VARIABLE countVal AS INTEGER INITIAL 0 NO-UNDO.

    METHOD PUBLIC INTEGER NextValue ():
        countVal = countVal + 1.
        RETURN countVal.
    END METHOD.
END CLASS.

DEFINE VARIABLE counter AS SecretCounter NO-UNDO.
counter = NEW SecretCounter().
PUT UNFORMATTED STRING(counter:NextValue()) " " STRING(counter:NextValue()) SKIP. /* 1 2 */
/* Accessing counter:countVal outside SecretCounter fails at compile time */
