MODULE TracingGC;
  IMPORT Kernel;

  TYPE
    Node = POINTER TO RECORD id: INTEGER; next: Node END;

  PROCEDURE RunCollection* (): INTEGER;
    VAR head, middle, tail, orphanA, orphanB: Node;
  BEGIN
    NEW(head); NEW(middle); NEW(tail);
    head.id := 1; middle.id := 2; tail.id := 3;
    head.next := middle; middle.next := tail;
    NEW(orphanA); NEW(orphanB);
    orphanA.next := orphanB; orphanB.next := orphanA;
    orphanA := NIL; orphanB := NIL;
    Kernel.Collect;
    RETURN head.next.next.id
  END RunCollection;

END TracingGC.
