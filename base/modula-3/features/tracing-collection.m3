MODULE TracingCollection;

IMPORT RTCollector, WeakRef;

TYPE
  ChainNode = OBJECT
    value: TEXT;
    next: ChainNode;
  END;

VAR
  head := NEW (ChainNode, value := "head");
  middle := NEW (ChainNode, value := "middle");
  tail := NEW (ChainNode, value := "tail");
  orphanA := NEW (ChainNode, value := "orphanA");
  orphanB := NEW (ChainNode, value := "orphanB");
  weakA, weakB: WeakRef.T;
BEGIN
  head.next := middle;
  middle.next := tail;
  orphanA.next := orphanB;
  orphanB.next := orphanA;
  weakA := WeakRef.FromRef (orphanA);
  weakB := WeakRef.FromRef (orphanB);
  orphanA := NIL;
  orphanB := NIL;
  RTCollector.Collect ();
  <* ASSERT head.next.next = tail *>
  EVAL WeakRef.ToRef (weakA);
  EVAL WeakRef.ToRef (weakB);
END TracingCollection.
