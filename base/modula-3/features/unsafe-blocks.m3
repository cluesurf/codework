(* Modula-3 scopes unsafe operations at the module boundary with UNSAFE MODULE. *)
UNSAFE MODULE UncheckedRead;

IMPORT Word;

TYPE
  IntPointer = UNTRACED REF INTEGER;

PROCEDURE ReadUnchecked (READONLY items: ARRAY OF INTEGER; index: INTEGER): INTEGER =
VAR
  baseWord := LOOPHOLE (ADR (items[0]), Word.T);
  targetWord := Word.Plus (baseWord, index * BYTESIZE (INTEGER));
  pointer := LOOPHOLE (targetWord, IntPointer);
BEGIN
  RETURN pointer^;
END ReadUnchecked;

CONST
  Values = ARRAY [0..2] OF INTEGER {10, 20, 30};
BEGIN
  (* ADR and LOOPHOLE are rejected at compile time in ordinary safe modules. *)
  EVAL ReadUnchecked (Values, 2);
END UncheckedRead.
