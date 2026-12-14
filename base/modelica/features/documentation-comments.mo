function double "Returns twice the supplied integer."
  input Integer n "Input integer to double";
  output Integer result "Computed value equal to 2 * n";
algorithm
  result := 2 * n;
  annotation (
    Documentation(info = "<html><p>Doubles <code>n</code> and returns <code>2 * n</code>.</p></html>")
  );
end double;
