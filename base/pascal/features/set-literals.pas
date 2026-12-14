{$mode objfpc}{$H+}
program SetLiterals;

type
  TTag = (ttRed, ttBlue, ttGreen);
  TTagSet = set of TTag;

function UniqueTagCount: Integer;
var
  Tags: TTagSet;
  Tag: TTag;
begin
  Tags := [ttRed, ttBlue, ttRed, ttGreen];
  Result := 0;
  for Tag in Tags do
    Inc(Result);
end;

begin
  WriteLn(UniqueTagCount);
end.
