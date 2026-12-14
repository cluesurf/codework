{$mode objfpc}{$H+}
program ImplicitReceiver;

type
  TCounter = class
  public
    Value: Integer;
    constructor Create(InitialValue: Integer);
    procedure Add(Delta: Integer);
  end;

constructor TCounter.Create(InitialValue: Integer);
begin
  Value := InitialValue;
end;

procedure TCounter.Add(Delta: Integer);
begin
  Inc(Value, Delta);
end;

var
  Counter: TCounter;
begin
  Counter := TCounter.Create(10);
  try
    with Counter do
    begin
      Add(5);
      Add(3);
    end;
    WriteLn(Counter.Value);
  finally
    Counter.Free;
  end;
end.
