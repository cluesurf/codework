final class Customer {
    let name: String
    var card: CreditCard?
    init(name: String) { self.name = name }
}

final class CreditCard {
    unowned let owner: Customer
    init(owner: Customer) { self.owner = owner }
}

var customer: Customer? = Customer(name: "Ada")
customer?.card = CreditCard(owner: customer!)
print(customer?.card?.owner.name ?? "none")
customer = nil
