function recordSign
  input Real n;
  input String log[:];
  output String updated[size(log, 1) + 1];
protected
  String entry;
algorithm
  if n > 0 then
    entry := "pos";
  elseif n == 0 then
    entry := "zero";
  else
    entry := "neg";
  end if;
  updated := cat(1, log, {entry});
end recordSign;
