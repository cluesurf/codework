/* Pure persistent procedure library for Progress ABL hello world */
PROCEDURE helloWorld:
    DEFINE OUTPUT PARAMETER pcMessage AS CHARACTER NO-UNDO.
    pcMessage = "Hello, world!".
END PROCEDURE.
