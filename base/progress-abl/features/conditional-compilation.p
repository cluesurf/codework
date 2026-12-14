/* Preprocessor &IF selects platform code before compilation */
FUNCTION platform-sep RETURNS CHARACTER ():
    &IF OPSYS = "WIN32" &THEN
        RETURN CHR(92).
    &ELSE
        RETURN "/".
    &ENDIF
END FUNCTION.

PUT UNFORMATTED platform-sep() SKIP.
