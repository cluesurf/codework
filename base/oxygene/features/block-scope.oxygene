namespace BlockScopeDemo;

method ShadowInBlock: tuple of (Integer, Integer);
begin
  var total := 10;
  var innerTotal: Integer;
  begin
    var total := 25;
    innerTotal := total;
  end;
  exit (innerTotal, total);
end;

end.
