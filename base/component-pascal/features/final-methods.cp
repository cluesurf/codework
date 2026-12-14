MODULE FinalMethods;

  TYPE
    TokenIssuer* = POINTER TO EXTENSIBLE RECORD END;
    CustomIssuer* = POINTER TO RECORD (TokenIssuer) END;

  (* Final method: NEW without EXTENSIBLE cannot be overridden *)
  PROCEDURE (t: TokenIssuer) Algorithm* (OUT out: ARRAY OF CHAR), NEW;
  BEGIN
    out := "SHA-256"
  END Algorithm;

  PROCEDURE (t: TokenIssuer) Label* (OUT out: ARRAY OF CHAR), NEW, EXTENSIBLE;
  BEGIN
    out := "default"
  END Label;

  PROCEDURE (c: CustomIssuer) Label* (OUT out: ARRAY OF CHAR);
  BEGIN
    out := "custom"
  END Label;

END FinalMethods.
