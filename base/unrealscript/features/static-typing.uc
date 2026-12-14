class InvoiceMath extends Object;

function int LineTotal(int UnitPrice, int Quantity) {
    return UnitPrice * Quantity;
}

function int ComputeOrder() {
    local int Total;
    Total = LineTotal(15, 3);
    return Total;
}
