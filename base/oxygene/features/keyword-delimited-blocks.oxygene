namespace ControlDemo;

method ClassifySign(n: Integer): String;
begin
  if n > 0 then begin
    exit 'positive';
  end
  else if n < 0 then begin
    exit 'negative';
  end
  else begin
    exit 'zero';
  end;
end;

end.
