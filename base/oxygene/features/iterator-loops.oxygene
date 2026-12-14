namespace IteratorLoopDemo;

method TotalWordLength: Integer;
begin
  var words := ['ant', 'bear', 'cat'];
  var total := 0;
  for each word in words do
    total := total + word.Length;
  exit total;
end;

end.
