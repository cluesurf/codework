program SetLiterals;
type
  TTag = (Red, Blue, Green);
  TTagSet = set of TTag;
var
  tags: TTagSet;
  t: TTag;
  count: Integer;
begin
  tags := [Red, Blue, Red, Green];
  count := 0;
  for t := Red to Green do
    if t in tags then
      Inc(count);
  WriteLn(count); { 3 }
end.
