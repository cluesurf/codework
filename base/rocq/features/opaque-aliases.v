From Coq Require Import String.
Open Scope string_scope.

Module Type AUTH.
  Parameter Token : Type.
  Parameter issue_token : string -> Token.
  Parameter token_prefix : Token -> string.
  Axiom prefix_of_issued :
    forall raw, token_prefix (issue_token raw) = substring 0 3 raw.
End AUTH.

Module Auth : AUTH.
  Definition Token : Type := string.
  Definition issue_token (raw : string) : Token := raw.
  Definition token_prefix (t : Token) : string := substring 0 3 t.
  Lemma prefix_of_issued :
    forall raw, token_prefix (issue_token raw) = substring 0 3 raw.
  Proof. reflexivity. Qed.
End Auth.

Lemma valid_prefix : Auth.token_prefix (Auth.issue_token "abc123") = "abc".
Proof. rewrite Auth.prefix_of_issued. reflexivity. Qed.

Fail Check Auth.token_prefix "abc123".
