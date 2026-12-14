{$mode objfpc}{$H+}
program InterfacesDemo;

type
  IGreeter = interface
    function Greet(const Name: string): string;
  end;

  TFriendlyGreeter = class(TInterfacedObject, IGreeter)
  public
    function Greet(const Name: string): string;
  end;

function TFriendlyGreeter.Greet(const Name: string): string;
begin
  Result := 'Hello, ' + Name + '!';
end;

var
  Greeter: IGreeter;
begin
  Greeter := TFriendlyGreeter.Create;
  WriteLn(Greeter.Greet('Ada'));
end.
