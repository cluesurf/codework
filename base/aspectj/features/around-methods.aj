class Order {
    final int amount;
    Order(int amount) { this.amount = amount; }
    int compute() { return amount; }
}

class AuditedOrder extends Order {
    AuditedOrder(int amount) { super(amount); }
}

public aspect AuditedOrderAround {
    int around(AuditedOrder order):
        execution(int Order+.compute()) && this(order) {
        System.out.println("before");
        return proceed(order) + 5;
    }
}
