public struct BillingSeal {
    fileprivate init() {}
}

public protocol PaymentKind {
    var seal: BillingSeal { get }
    var label: String { get }
}

public struct Card: PaymentKind {
    public let seal = BillingSeal()
    public let label = "card"
}

public struct Cash: PaymentKind {
    public let seal = BillingSeal()
    public let label = "cash"
}

func describePayment(_ kind: any PaymentKind) -> String {
    kind.label
}

print(describePayment(Card()), describePayment(Cash()))
