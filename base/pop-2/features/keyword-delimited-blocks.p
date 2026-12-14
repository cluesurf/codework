comment Keyword-delimited function and conditional blocks in POP-2;
function classify_sign n;
  if n > 0 then
    'positive'
  elseif n < 0 then
    'negative'
  else
    'zero'
  close
end;

classify_sign(7) =>
classify_sign(-3) =>
classify_sign(0) =>
