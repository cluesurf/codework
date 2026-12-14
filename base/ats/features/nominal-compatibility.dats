#include "share/atspre_staload.hats"

datatype account = Account of (int)
datatype customer = Customer of (int)

fun close_account (target: account): string = let
  val Account (id) = target
in
  strptr2string (string0_append ("closed-", strptr2string (g0int2string (id))))
end

implement main0 () = let
  val acct = Account (1)
  val cust = Customer (1)
  val status = close_account (acct)
  // Rejecting structurally identical but nominally distinct Customer:
  // val bad = close_account (cust)
  val Customer (customer_id) = cust
  val () = assertloc (status = "closed-1" && customer_id = 1)
in
  println! (status)
end
