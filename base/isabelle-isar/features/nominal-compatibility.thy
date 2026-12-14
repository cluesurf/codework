theory NominalCompatibility
  imports Main
begin

datatype account = Account (account_id: int)
datatype customer = Customer (customer_id: int)

definition closeAccount :: "account \<Rightarrow> int" where
  "closeAccount acc = account_id acc"

(* Passing Customer 1 to closeAccount is rejected by the type checker. *)
lemma "closeAccount (Account 1) = 1"
  by (simp add: closeAccount_def)

end
