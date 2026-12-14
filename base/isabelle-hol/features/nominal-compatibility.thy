theory NominalCompatibility
  imports Main
begin

datatype account = Account nat
datatype customer = Customer nat

fun nat_str :: "nat \<Rightarrow> string" where
  "nat_str n =
    (if n < 10 then [char_of (48 + n)]
     else nat_str (n div 10) @ [char_of (48 + n mod 10)])"

fun close_account :: "account \<Rightarrow> string" where
  "close_account (Account aid) = ''closed-'' @ nat_str aid"

(* Passing `Customer 1` to `close_account` fails static type checking. *)
lemma close_account_check:
  "close_account (Account 1) = ''closed-1''"
  by eval

end
