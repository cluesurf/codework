/* FOR EACH iterates lazily over a TEMP-TABLE collection without manual indexing */
DEFINE TEMP-TABLE ttWord NO-UNDO
    FIELD wordText AS CHARACTER.

DEFINE VARIABLE totalChars AS INTEGER INITIAL 0 NO-UNDO.

CREATE ttWord. ttWord.wordText = "ant".
CREATE ttWord. ttWord.wordText = "bear".
CREATE ttWord. ttWord.wordText = "cat".

FOR EACH ttWord NO-LOCK:
    totalChars = totalChars + LENGTH(ttWord.wordText).
END.

PUT UNFORMATTED STRING(totalChars) SKIP. /* 10 */
