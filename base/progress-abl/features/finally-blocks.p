/* FINALLY executes on both normal completion and thrown errors */
BLOCK-LEVEL ON ERROR UNDO, THROW.

DEFINE TEMP-TABLE ttLog NO-UNDO
    FIELD entryText AS CHARACTER.

PROCEDURE runWithCleanup:
    DEFINE INPUT PARAMETER shouldFail AS LOGICAL NO-UNDO.

    CREATE ttLog. ttLog.entryText = "open".
    IF shouldFail THEN
        UNDO, THROW NEW Progress.Lang.AppError("Forced failure", 1).

    FINALLY:
        CREATE ttLog. ttLog.entryText = "closed".
    END FINALLY.
END PROCEDURE.

RUN runWithCleanup (FALSE).
DO:
    RUN runWithCleanup (TRUE).
    CATCH err AS Progress.Lang.Error:
    END CATCH.
END.

FOR EACH ttLog NO-LOCK:
    PUT UNFORMATTED ttLog.entryText SKIP. /* open, closed, open, closed */
END.
