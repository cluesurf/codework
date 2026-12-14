/* Preprocessor &SCOPED-DEFINE acts as a compile-time constant in Progress ABL */
&SCOPED-DEFINE MAX_RETRIES 3

FUNCTION totalAttempts RETURNS INTEGER (INPUT extra AS INTEGER):
    RETURN {&MAX_RETRIES} + extra.
END FUNCTION.

PUT UNFORMATTED STRING(totalAttempts(2)) SKIP. /* 5 */
