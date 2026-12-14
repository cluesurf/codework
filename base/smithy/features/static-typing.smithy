$version: "2.0"

namespace example.billing

@examples([
    {
        title: "Multiply unit price by quantity"
        input: { unitPrice: 15, quantity: 3 }
        output: { total: 45 }
    }
])
operation LineTotal {
    input := {
        @required
        unitPrice: Integer
        @required
        quantity: Integer
    }
    output := {
        @required
        total: Integer
    }
}
