(* Companion interface Auth.i3:
   INTERFACE Auth;
   TYPE Token <: REFANY;
   PROCEDURE IssueToken (raw: TEXT): Token;
   PROCEDURE TokenPrefix (t: Token): TEXT;
   END Auth. *)
MODULE Auth;

IMPORT Text;

REVEAL
  Token = BRANDED "Auth.Token" REF TEXT;

PROCEDURE IssueToken (raw: TEXT): Token =
VAR
  wrapped := NEW (Token);
BEGIN
  wrapped^ := raw;
  RETURN wrapped;
END IssueToken;

PROCEDURE TokenPrefix (t: Token): TEXT =
BEGIN
  RETURN Text.Sub (t^, 0, 3);
END TokenPrefix;

BEGIN
END Auth.
