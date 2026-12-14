MODULE Csv;
  PROCEDURE Format* (IN x: ARRAY OF CHAR; OUT out: ARRAY OF CHAR);
  BEGIN out := x + ",csv" END Format;
END Csv.

MODULE Tsv;
  PROCEDURE Format* (IN x: ARRAY OF CHAR; OUT out: ARRAY OF CHAR);
  BEGIN out := x + 09X + "tsv" END Format;
END Tsv.

MODULE Main;
  IMPORT Csv, Tsv;
  PROCEDURE Run* (OUT a, b: ARRAY OF CHAR);
  BEGIN
    Csv.Format("row", a);
    Tsv.Format("row", b)
  END Run;
END Main.
