program StringConcatenationOperator;

{$APPTYPE CONSOLE}

function JoinName(const First, Last: string): string;
begin
  Result := First + ' ' + Last;
end;

begin
  WriteLn(JoinName('Ada', 'Lovelace'));
  WriteLn('v' + '2');
end.
