namespace ExceptionsDemo;

method ParsePositive(text: String): Integer;
begin
  var value := Convert.ToInt32(text);
  if value <= 0 then
    raise new ArgumentException('Value must be positive');
  exit value;
end;

method SafeParse(text: String): Integer;
begin
  try
    exit ParsePositive(text);
  except
    on E: Exception do
      exit 0;
  end;
end;

end.
