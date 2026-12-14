$version: "2.0"

namespace example.billing

@length(min: 1)
list AmountList {
    member: Double
}

structure Invoice {
    @required
    id: String
    @required
    items: AmountList
}

operation ValidateInvoice {
    input := { @required invoice: Invoice }
    output := { @required valid: Boolean }
}
