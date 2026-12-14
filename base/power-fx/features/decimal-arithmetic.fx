// Power Fx Decimal() performs exact base-10 arithmetic without binary drift
sumMatches = Decimal("0.1") + Decimal("0.2") = Decimal("0.3"); // true
invoiceTotal = Decimal("19.99") * Decimal("3");                // 59.97

addTax(subtotal: Decimal, rate: Decimal): Decimal =
    subtotal * (Decimal("1") + rate);

withTax = addTax(invoiceTotal, Decimal("0.08")); // 64.7676
