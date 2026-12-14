program ImplicitReceiver;

{$APPTYPE CONSOLE}

type
  TCounter = record
    Value: Integer;
    procedure Add(Delta: Integer);
  end;

procedure TCounter.Add(Delta: Integer);
begin
  Inc(Value, Delta);
end;

var
  Counter: TCounter;
begin
  Counter.Value := 10;
  with Counter do
  begin
    Add(5);
    Add(3);
  end;
  WriteLn(Counter.Value);
end.
