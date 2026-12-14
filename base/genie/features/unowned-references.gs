[indent=4]

class CreditCard : Object
    prop readonly owner : unowned Customer
    construct (owner : Customer)
        _owner = owner

class Customer : Object
    prop readonly name : string
    prop card : CreditCard?
    construct (name : string)
        _name = name

init
    customer : Customer? = new Customer ("Ada")
    customer.card = new CreditCard (customer)
    print ("owner=%s", customer.card.owner.name)
    customer = null
