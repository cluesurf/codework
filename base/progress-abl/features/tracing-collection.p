/* OpenEdge AVM garbage collection reclaims unreachable OOABL graphs including cycles */
CLASS ChainNode:
    DEFINE PUBLIC PROPERTY Label    AS CHARACTER NO-UNDO GET. PRIVATE SET.
    DEFINE PUBLIC PROPERTY NextNode AS ChainNode NO-UNDO GET. SET.
    CONSTRUCTOR PUBLIC ChainNode (INPUT labelText AS CHARACTER):
        Label = labelText.
    END CONSTRUCTOR.
END CLASS.

DEFINE VARIABLE headNode AS ChainNode NO-UNDO.
DEFINE VARIABLE orphanA  AS ChainNode NO-UNDO.
DEFINE VARIABLE orphanB  AS ChainNode NO-UNDO.

headNode = NEW ChainNode("head").
headNode:NextNode = NEW ChainNode("middle").
headNode:NextNode:NextNode = NEW ChainNode("tail").

orphanA = NEW ChainNode("orphanA").
orphanB = NEW ChainNode("orphanB").
orphanA:NextNode = orphanB.
orphanB:NextNode = orphanA.
ASSIGN orphanA = ? orphanB = ?. /* Cycle is unreachable and eligible for GC */

PUT UNFORMATTED headNode:NextNode:NextNode:Label SKIP. /* tail */
