/* Compound blocks open with DO/FUNCTION and close with explicit END keywords */
FUNCTION classifySign RETURNS CHARACTER (INPUT valueIn AS INTEGER):
    IF valueIn > 0 THEN DO:
        RETURN "positive".
    END.
    ELSE IF valueIn < 0 THEN DO:
        RETURN "negative".
    END.
    ELSE DO:
        RETURN "zero".
    END.
END FUNCTION.

PUT UNFORMATTED classifySign(5) " " classifySign(-2) " " classifySign(0) SKIP.
