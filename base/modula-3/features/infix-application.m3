MODULE InfixApplication;

(* Modula-3 provides built-in keyword infix operators such as MOD, DIV, AND, OR, and IN. *)
PROCEDURE Divides (divisor, dividend: INTEGER): BOOLEAN =
BEGIN
  RETURN (divisor # 0) AND (dividend MOD divisor = 0);
END Divides;

VAR
  dividesTwelve := Divides (3, 12);
  fiveDividesTwelve := Divides (5, 12);
BEGIN
  EVAL dividesTwelve;
  EVAL fiveDividesTwelve;
END InfixApplication.
