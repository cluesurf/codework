/* = compares object reference identity while :Equals compares structural equality */
CLASS Node:
    DEFINE PUBLIC PROPERTY Val AS INTEGER NO-UNDO GET. PRIVATE SET.

    CONSTRUCTOR PUBLIC Node (INPUT v AS INTEGER):
        Val = v.
    END CONSTRUCTOR.

    METHOD PUBLIC OVERRIDE LOGICAL Equals (INPUT other AS Progress.Lang.Object):
        IF NOT TYPE-OF(other, Node) THEN RETURN FALSE.
        RETURN Val = CAST(other, Node):Val.
    END METHOD.
END CLASS.

DEFINE VARIABLE firstNode  AS Node NO-UNDO.
DEFINE VARIABLE secondNode AS Node NO-UNDO.
DEFINE VARIABLE sameNode   AS Node NO-UNDO.

firstNode  = NEW Node(1).
secondNode = NEW Node(1).
sameNode   = firstNode.

PUT UNFORMATTED STRING(firstNode = sameNode) " "
                STRING(firstNode = secondNode) " "
                STRING(firstNode:Equals(secondNode)) SKIP. /* yes no yes */
