MODULE SelectiveImports;
  IMPORT Stats;

  (* Bind only Min and Max into local scope; Stats.Abs stays excluded *)
  PROCEDURE Min* (a, b: INTEGER): INTEGER;
  BEGIN RETURN Stats.Min(a, b) END Min;

  PROCEDURE Max* (a, b: INTEGER): INTEGER;
  BEGIN RETURN Stats.Max(a, b) END Max;

  PROCEDURE Demo* (): INTEGER;
  BEGIN
    RETURN Min(3, 7)
  END Demo;

END SelectiveImports.
