module Orders {
  fun lineTotal (unitPrice : Number, quantity : Number) : Number {
    unitPrice * quantity
  }

  fun sample : Number {
    lineTotal(15, 3)
  }
}
