component OrderTotal {
  state price : Number = 10
  state quantity : Number = 3

  get total : Number {
    price * quantity
  }

  fun setQuantityFive : Promise(Void) {
    next { quantity: 5 }
  }

  fun render : Html {
    <div>"Total: #{total}"</div>
  }
}
