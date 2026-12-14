/* ABSTRACT classes declare unimplemented methods that concrete subclasses must override */
CLASS Shape ABSTRACT:
    METHOD PUBLIC ABSTRACT DECIMAL Area ().

    METHOD PUBLIC CHARACTER Summary ():
        RETURN "area=" + STRING(THIS-OBJECT:Area(), ">>>9.9").
    END METHOD.
END CLASS.

CLASS Rectangle INHERITS Shape:
    DEFINE PRIVATE VARIABLE widthVal  AS DECIMAL NO-UNDO.
    DEFINE PRIVATE VARIABLE heightVal AS DECIMAL NO-UNDO.

    CONSTRUCTOR PUBLIC Rectangle (INPUT w AS DECIMAL, INPUT h AS DECIMAL):
        widthVal  = w.
        heightVal = h.
    END CONSTRUCTOR.

    METHOD PUBLIC OVERRIDE DECIMAL Area ():
        RETURN widthVal * heightVal.
    END METHOD.
END CLASS.

DEFINE VARIABLE rect AS Shape NO-UNDO.
rect = NEW Rectangle(4.0, 5.0).
PUT UNFORMATTED rect:Summary() SKIP. /* area=20.0 */
