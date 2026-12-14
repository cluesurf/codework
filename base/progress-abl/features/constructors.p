/* Constructors validate inputs and establish class invariants on instantiation */
BLOCK-LEVEL ON ERROR UNDO, THROW.

CLASS Rectangle:
    DEFINE PUBLIC PROPERTY Width  AS INTEGER NO-UNDO GET. PRIVATE SET.
    DEFINE PUBLIC PROPERTY Height AS INTEGER NO-UNDO GET. PRIVATE SET.
    DEFINE PUBLIC PROPERTY Area   AS INTEGER NO-UNDO GET. PRIVATE SET.

    CONSTRUCTOR PUBLIC Rectangle (INPUT w AS INTEGER, INPUT h AS INTEGER):
        IF w <= 0 OR h <= 0 THEN
            UNDO, THROW NEW Progress.Lang.AppError("Dimensions must be positive", 1).
        ASSIGN
            Width  = w
            Height = h
            Area   = w * h.
    END CONSTRUCTOR.
END CLASS.

DEFINE VARIABLE rect AS Rectangle NO-UNDO.
rect = NEW Rectangle(3, 6).
PUT UNFORMATTED STRING(rect:Width) "x" STRING(rect:Height) "=" STRING(rect:Area) SKIP.
