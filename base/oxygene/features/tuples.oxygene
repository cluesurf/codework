namespace TuplesDemo;

method DescribePioneer: String;
begin
  var entry: tuple of (String, Integer) := ('Ada', 1843);
  exit $"{entry[0]} ({entry[1]})";
end;

end.
