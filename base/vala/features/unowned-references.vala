class Customer : Object {
    public string name;
    public CreditCard? card;

    public Customer (string name) {
        this.name = name;
    }
}

class CreditCard : Object {
    public unowned Customer owner;

    public CreditCard (Customer owner) {
        this.owner = owner;
    }
}

void main () {
    Customer? customer = new Customer ("Ada");
    customer.card = new CreditCard (customer);
    if (customer.card != null) {
        print ("%s\n", customer.card.owner.name);
    }
    customer = null;
}
