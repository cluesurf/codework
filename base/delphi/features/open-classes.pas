program OpenClasses;

{$APPTYPE CONSOLE}

type
  TIntegerParityHelper = record helper for Integer
    function IsEvenNumber: Boolean;
  end;

function TIntegerParityHelper.IsEvenNumber: Boolean;
begin
  Result := (Self mod 2) = 0;
end;

begin
  WriteLn(Integer(4).IsEvenNumber);
  WriteLn(Integer(7).IsEvenNumber);
end.
