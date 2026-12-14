Object subclass: Pricing [
    Pricing class >> addTenLocally: amount [
        | localAmount |
        localAmount := amount + 10.
        ^localAmount
    ]
]

Eval [
    | price adjusted |
    price := 50.
    adjusted := Pricing addTenLocally: price.
    Transcript show: adjusted printString; cr.
    Transcript show: price printString; cr.
]
