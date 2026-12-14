% Conjecture certifying value 63 is achievable and optimal within capacity 15
include('code.p').

tff(knapsack_optimal_63, conjecture,
    ( ?[X1:$int, X2:$int, X3:$int, X4:$int, X5:$int, X6:$int, W:$int]:
        feasible_knapsack(X1, X2, X3, X4, X5, X6, W, 63) )
    &
    ( ![X1:$int, X2:$int, X3:$int, X4:$int, X5:$int, X6:$int, W:$int, V:$int]:
        ( feasible_knapsack(X1, X2, X3, X4, X5, X6, W, V) => $lesseq(V, 63) ) )).
