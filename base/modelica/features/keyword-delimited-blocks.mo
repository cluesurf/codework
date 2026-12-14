function classifySign
  input Real n;
  output String label;
algorithm
  if n > 0 then
    label := "positive";
  elseif n < 0 then
    label := "negative";
  else
    label := "zero";
  end if;
end classifySign;
