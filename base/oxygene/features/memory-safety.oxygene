namespace NonGcSafetyDemo;

uses
  RemObjects.Elements.RTL;

method SumReadOnly(const items: sequence of Integer): Integer;
begin
  var total := 0;
  for each v in items do
    total := total + v;
  exit total;
end;

method Run: tuple of (Integer, Integer);
begin
  var owned := new List<Integer>([1, 2, 3]);
  var total := SumReadOnly(owned);
  owned.Add(4);
  exit (total, owned.Count);
end;

end.
