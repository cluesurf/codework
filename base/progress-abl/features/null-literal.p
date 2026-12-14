/* The Unknown value literal (?) represents absent values in Progress ABL */
FUNCTION display-name RETURNS CHARACTER (INPUT nickname AS CHARACTER):
    IF nickname = ? THEN
        RETURN "guest".
    RETURN nickname.
END FUNCTION.

DEFINE VARIABLE nickname AS CHARACTER INITIAL ? NO-UNDO.

PUT UNFORMATTED display-name(nickname) SKIP. /* guest */
PUT UNFORMATTED display-name("Ada") SKIP.    /* Ada */
