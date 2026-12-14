(* Arguments evaluate eagerly and pass by value; local shadowing leaves caller intact. *)
fun addTenLocally amount =
  let
    val amount = amount + 10
  in
    amount
  end

val price = 50
val adjusted = addTenLocally price

val () =
  print (
    "returned=" ^ Int.toString adjusted ^
    " caller=" ^ Int.toString price ^ "\n"
  )
