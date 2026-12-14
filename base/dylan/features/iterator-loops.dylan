define function total-length () => (total :: <integer>)
  let words = #["ant", "bear", "cat"];
  let total = 0;
  for (word in words)
    total := total + word.size;
  end for;
  total
end function;

total-length(); // 10
