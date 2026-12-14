MODULE AbstractMethods;
  IMPORT Strings;

  TYPE
    Shape* = POINTER TO ABSTRACT RECORD END;
    Rectangle* = POINTER TO RECORD (Shape) width*, height*: REAL END;

  PROCEDURE (s: Shape) Area* (): REAL, NEW, ABSTRACT;

  PROCEDURE (s: Shape) Summary* (OUT out: ARRAY OF CHAR), NEW;
    VAR buf: ARRAY 32 OF CHAR;
  BEGIN
    Strings.RealToString(s.Area(), buf);
    out := "area=" + buf
  END Summary;

  PROCEDURE (r: Rectangle) Area* (): REAL;
  BEGIN
    RETURN r.width * r.height
  END Area;

END AbstractMethods.
