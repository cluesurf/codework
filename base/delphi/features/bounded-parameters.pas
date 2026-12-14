program BoundedParameters;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TOrdered = class abstract
  public
    function CompareTo(Other: TOrdered): Integer; virtual; abstract;
  end;

  TOrderedInt = class(TOrdered)
  public
    Value: Integer;
    constructor Create(AValue: Integer);
    function CompareTo(Other: TOrdered): Integer; override;
  end;

  TOrderedText = class(TOrdered)
  public
    Value: string;
    constructor Create(const AValue: string);
    function CompareTo(Other: TOrdered): Integer; override;
  end;

  TToken = class
  end;

  TBounds = record
    class function Largest<T: TOrdered>(First, Second: T): T; static;
  end;

constructor TOrderedInt.Create(AValue: Integer);
begin
  Value := AValue;
end;

function TOrderedInt.CompareTo(Other: TOrdered): Integer;
begin
  Result := Value - (Other as TOrderedInt).Value;
end;

constructor TOrderedText.Create(const AValue: string);
begin
  Value := AValue;
end;

function TOrderedText.CompareTo(Other: TOrdered): Integer;
begin
  Result := CompareStr(Value, (Other as TOrderedText).Value);
end;

class function TBounds.Largest<T>(First, Second: T): T;
begin
  if First.CompareTo(Second) >= 0 then
    Result := First
  else
    Result := Second;
end;

var
  NumA, NumB: TOrderedInt;
  TextA, TextB: TOrderedText;
begin
  NumA := TOrderedInt.Create(7);
  NumB := TOrderedInt.Create(12);
  TextA := TOrderedText.Create('apple');
  TextB := TOrderedText.Create('pear');
  try
    WriteLn(TBounds.Largest<TOrderedInt>(NumA, NumB).Value);
    WriteLn(TBounds.Largest<TOrderedText>(TextA, TextB).Value);
    // TBounds.Largest<TToken>(TokenA, TokenB); // Compile error: TToken does not inherit TOrdered
  finally
    NumA.Free;
    NumB.Free;
    TextA.Free;
    TextB.Free;
  end;
end.
