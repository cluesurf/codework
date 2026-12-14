From Coq Require Import String Byte.
Open Scope string_scope.

Record Email := MkEmail { raw : string }.

Definition email_of_bytes (bs : list byte) : Email :=
  MkEmail (string_of_list_byte bs).

Definition bytes_of_email (e : Email) : list byte :=
  list_byte_of_string (raw e).

Declare Scope email_scope.
Delimit Scope email_scope with email.
String Notation Email email_of_bytes bytes_of_email : email_scope.

Definition contact : Email := "ada@example.org"%email.

Example contact_raw : raw contact = "ada@example.org" := eq_refl.
