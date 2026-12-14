MODULE TypeAliases;

TYPE
  Point2D = ARRAY [0..1] OF LONGREAL;

PROCEDURE Manhattan (READONLY p: Point2D): LONGREAL =
BEGIN
  RETURN ABS (p[0]) + ABS (p[1]);
END Manhattan;

CONST
  Pair = ARRAY [0..1] OF LONGREAL {3.0D0, 4.0D0};
BEGIN
  (* Point2D and ARRAY [0..1] OF LONGREAL are structurally interchangeable. *)
  EVAL Manhattan (Pair);
END TypeAliases.
