define function update-score () => (final :: <integer>)
  let score = 10;
  score := score + 15;
  score := 40;
  score
end function;

update-score(); // 40
