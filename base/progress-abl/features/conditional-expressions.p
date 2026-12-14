/* Inline IF / THEN / ELSE expressions yield a value directly */
FUNCTION classifyTemp RETURNS CHARACTER (INPUT temp AS INTEGER):
    DEFINE VARIABLE tier AS CHARACTER NO-UNDO.

    tier = IF temp >= 30 THEN "hot"
           ELSE IF temp >= 15 THEN "mild"
           ELSE "cold".
    RETURN tier.
END FUNCTION.

PUT UNFORMATTED classifyTemp(32) " " classifyTemp(20) " " classifyTemp(5) SKIP.
