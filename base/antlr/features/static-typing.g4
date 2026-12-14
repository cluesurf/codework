grammar LineTotal;

lineTotal[int unitPrice, int quantity] returns [int total]
    : EOF { $total = $unitPrice * $quantity; }
    ;
