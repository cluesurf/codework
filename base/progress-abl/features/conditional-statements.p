/* IF / ELSE IF / ELSE statements execute exactly one matching branch */
PROCEDURE recordSign:
    DEFINE INPUT        PARAMETER valueIn AS INTEGER   NO-UNDO.
    DEFINE INPUT-OUTPUT PARAMETER logList AS CHARACTER NO-UNDO.
    DEFINE VARIABLE tag AS CHARACTER NO-UNDO.

    IF valueIn > 0 THEN DO:
        tag = "pos".
    END.
    ELSE IF valueIn = 0 THEN DO:
        tag = "zero".
    END.
    ELSE DO:
        tag = "neg".
    END.

    logList = IF logList = "" THEN tag ELSE logList + "," + tag.
END PROCEDURE.

DEFINE VARIABLE signLog AS CHARACTER INITIAL "" NO-UNDO.
RUN recordSign (4, INPUT-OUTPUT signLog).
RUN recordSign (0, INPUT-OUTPUT signLog).
RUN recordSign (-9, INPUT-OUTPUT signLog).
PUT UNFORMATTED signLog SKIP. /* pos,zero,neg */
