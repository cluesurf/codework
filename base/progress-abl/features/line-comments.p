// Return double the integer argument (OpenEdge 11.6+ line comments)
FUNCTION doubleValue RETURNS INTEGER (INPUT valueIn AS INTEGER):
    RETURN 2 * valueIn. // Multiply input by 2
END FUNCTION.

PUT UNFORMATTED STRING(doubleValue(6)) SKIP.  // 12
PUT UNFORMATTED STRING(doubleValue(-3)) SKIP. // -6
