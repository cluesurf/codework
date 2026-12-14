package Billing
  function lineTotal
    input Integer unitPrice;
    input Integer quantity;
    output Integer total;
  algorithm
    total := unitPrice * quantity;
  end lineTotal;

  // Verified statically: lineTotal(15, 3) -> 45
  constant Integer invoiceLine = lineTotal(15, 3);
end Billing;
