namespace StaticTypingDemo;

method LineTotal(unitPrice: Integer; quantity: Integer): Integer;
begin
  exit unitPrice * quantity;
end;

method Run: Integer;
begin
  exit LineTotal(15, 3);
end;

end.
