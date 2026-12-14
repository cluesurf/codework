From Coq Require Import String.
Open Scope string_scope.

Definition format_tag (prefix text : string) : string :=
  prefix ++ text.

Definition info_log : string -> string :=
  format_tag "[info] ".

Example info_ready : info_log "ready" = "[info] ready" := eq_refl.
