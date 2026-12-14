function totalWordLength
  output Integer total;
protected
  constant String words[3] = {"ant", "bear", "cat"};
algorithm
  total := 0;
  for word in words loop
    total := total + Modelica.Utilities.Strings.length(word);
  end for;
end totalWordLength;
