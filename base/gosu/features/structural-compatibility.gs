structure Labeled {
  property get Label() : String
}

class Product {
  var _label : String as readonly Label
  var _price : int as readonly Price

  construct(label : String, price : int) {
    _label = label
    _price = price
  }
}

function printLabel(item : Labeled) : String {
  return "Label is ${item.Label}"
}

// Product never declares "implements Labeled", yet satisfies it structurally.
print(printLabel(new Product("Tea", 5)))
