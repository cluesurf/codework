fun addTenLocally (amount : int) : int =
  let
    val amount = amount + 10
  in
    amount
  end

val price = 50
val raised = addTenLocally price
val zeroRaised = addTenLocally 0

val checked = (raised = 60) andalso (price = 50) andalso (zeroRaised = 10)
