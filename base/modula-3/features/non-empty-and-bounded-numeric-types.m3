MODULE BoundedNumericTypes;

TYPE
  Percentage = [0..100];

PROCEDURE ScaleScore (p: Percentage): INTEGER =
BEGIN
  RETURN p;
END ScaleScore;

BEGIN
  (* ScaleScore (120) violates the [0..100] subrange constraint. *)
  EVAL ScaleScore (75);
END BoundedNumericTypes.
