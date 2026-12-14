MODULE WeakReferences;

IMPORT RTCollector, WeakRef;

TYPE
  CacheNode = OBJECT
    label: TEXT;
  END;

VAR
  strongNode := NEW (CacheNode, label := "cache");
  weakNode := WeakRef.FromRef (strongNode);
  whileAlive: REFANY;
  afterCollect: REFANY;
BEGIN
  whileAlive := WeakRef.ToRef (weakNode);
  strongNode := NIL;
  RTCollector.Collect ();
  afterCollect := WeakRef.ToRef (weakNode);
  EVAL whileAlive;
  EVAL afterCollect;
END WeakReferences.
