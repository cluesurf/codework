From Coq Require Import String DecimalString.
Open Scope string_scope.

Record Book := MkBook {
  title : string;
  pages : nat
}.

Definition book_summary (book : Book) : string :=
  title book ++ " (" ++ NilZero.string_of_uint (Nat.to_uint (pages book)) ++ " pages)".

Definition sicp : Book := {| title := "SICP"; pages := 657 |}.

Example summary_check : book_summary sicp = "SICP (657 pages)" := eq_refl.
