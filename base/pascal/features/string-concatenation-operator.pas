{$mode objfpc}{$H+}
program StringConcatenationOperator;

function JoinText(const First, Separator, Last: string): string;
begin
  Result := First + Separator + Last;
end;

var
  First, Last, FullName: string;
begin
  First := 'Ada';
  Last := 'Lovelace';
  FullName := First + ' ' + Last;
  WriteLn(FullName);
  WriteLn(JoinText('v', '', '2'));
end.
