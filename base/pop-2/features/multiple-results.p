comment Leave both quotient and remainder on POP-2's open stack;
function divmod dividend divisor;
  vars q r;
  dividend // divisor -> q -> r;
  q, r
end;

vars quot rem_val;
divmod(17, 5) -> rem_val -> quot;
quot =>
rem_val =>
