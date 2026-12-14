class CallByValue {
  static Int addTenLocally(Int amount) {
    amount = amount + 10
    return amount
  }

  static Void main() {
    price := 50
    updated := addTenLocally(price)
    echo("returned=$updated price=$price")
  }
}
