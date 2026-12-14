% 0/1 Knapsack constraint axioms over 6 items with capacity 15 in TPTP TFF

tff(bit_type, type, bit: $int > $o).
tff(feasible_knapsack_type, type,
    feasible_knapsack: ($int * $int * $int * $int * $int * $int * $int * $int) > $o).

tff(bit_def, axiom,
    ![X:$int]: ( bit(X) <=> ( X = 0 | X = 1 ) )).

tff(feasible_knapsack_def, axiom,
    ![X1:$int, X2:$int, X3:$int, X4:$int, X5:$int, X6:$int, W:$int, V:$int]:
      ( feasible_knapsack(X1, X2, X3, X4, X5, X6, W, V)
      <=> ( bit(X1) & bit(X2) & bit(X3) & bit(X4) & bit(X5) & bit(X6)
          & W = $sum($product(2, X1),
                $sum($product(3, X2),
                $sum($product(4, X3),
                $sum($product(5, X4),
                $sum($product(9, X5), $product(7, X6))))))
          & V = $sum($product(10, X1),
                $sum($product(14, X2),
                $sum($product(16, X3),
                $sum($product(20, X4),
                $sum($product(35, X5), $product(29, X6))))))
          & $lesseq(W, 15) ) )).
