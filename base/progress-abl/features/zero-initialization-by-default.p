/* Uninitialized ABL fields and variables receive deterministic type-zero defaults */
DEFINE TEMP-TABLE ttMetrics NO-UNDO
    FIELD countVal   AS INTEGER
    FIELD ratioVal   AS DECIMAL
    FIELD activeFlag AS LOGICAL
    FIELD labelText  AS CHARACTER.

CREATE ttMetrics.

PUT UNFORMATTED
    "count="  STRING(ttMetrics.countVal)
    " ratio=" STRING(ttMetrics.ratioVal, "9.9")
    " active=" STRING(ttMetrics.activeFlag)
    " label=[" ttMetrics.labelText "]" SKIP. /* 0, 0.0, no, [] */
