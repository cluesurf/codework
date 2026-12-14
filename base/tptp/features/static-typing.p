% TFF (Typed First-Order Form) checks explicit signatures before proving
tff(line_total_type, type, line_total: ($int * $int) > $int).

tff(line_total_def, axiom,
    ![UnitPrice: $int, Quantity: $int]:
      ( line_total(UnitPrice, Quantity) = $product(UnitPrice, Quantity) ) ).

tff(line_total_check, conjecture,
    line_total(15, 3) = 45 ).
