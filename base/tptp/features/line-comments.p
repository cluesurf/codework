% Full-line comment declaring double_value on exact integers
tff(double_value_type, type, double_value: $int > $int).
tff(double_value_def, axiom,
    ![N: $int]:
      ( double_value(N) = $product(2, N) ) ). % Multiply N by 2

tff(double_value_check, conjecture,
    double_value(6) = 12 ).
