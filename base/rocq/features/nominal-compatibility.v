From Coq Require Import String DecimalString.
Open Scope string_scope.

Record Account := MkAccount { account_id : nat }.
Record Customer := MkCustomer { customer_id : nat }.

Definition close_account (account : Account) : string :=
  "closed-" ++ NilZero.string_of_uint (Nat.to_uint (account_id account)).

Example close_valid : close_account (MkAccount 1) = "closed-1" := eq_refl.

Fail Check close_account (MkCustomer 1).
