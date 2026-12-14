comment While loop checks n > 1 before entering the body;
function halvings n;
  vars count;
  0 -> count;
  while n > 1 do
    intof(n / 2) -> n;
    count + 1 -> count
  close;
  count
end;

halvings(1) =>
halvings(16) =>
