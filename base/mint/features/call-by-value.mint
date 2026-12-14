module ValuePassing {
  fun addTenLocally (amount : Number) : Number {
    let adjusted = amount + 10
    adjusted
  }

  fun demo : Tuple(Number, Number) {
    let price = 50
    let returned = addTenLocally(price)
    {returned, price}
  }
}
