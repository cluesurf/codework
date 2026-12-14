MODULE RecursiveTypes;

TYPE
  IntList = REF RECORD
    head: INTEGER;
    tail: IntList;
  END;

PROCEDURE Cons (head: INTEGER; tail: IntList): IntList =
VAR
  node := NEW (IntList);
BEGIN
  node.head := head;
  node.tail := tail;
  RETURN node;
END Cons;

PROCEDURE SumList (list: IntList): INTEGER =
BEGIN
  IF list = NIL THEN
    RETURN 0;
  END;
  RETURN list.head + SumList (list.tail);
END SumList;

VAR
  numbers: IntList;
BEGIN
  numbers := Cons (1, Cons (2, Cons (3, NIL)));
  EVAL SumList (numbers);
  EVAL SumList (NIL);
END RecursiveTypes.
