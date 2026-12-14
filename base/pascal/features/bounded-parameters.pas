{$mode objfpc}{$H+}
program BoundedParameters;

uses
  SysUtils;

type
  TOrdered = class
  public
    function CompareTo(Other: TOrdered): Integer; virtual; abstract;
  end;

  TIntItem = class(TOrdered)
  public
    Value: Integer;
    function CompareTo(Other: TOrdered): Integer; override;
  end;

  TTextItem = class(TOrdered)
  public
    Value: string;
    function CompareTo(Other: TOrdered): Integer; override;
  end;

  TToken = class
  end;

function TIntItem.CompareTo(Other: TOrdered): Integer;
begin
  Result := Value - (Other as TIntItem).Value;
end;

function TTextItem.CompareTo(Other: TOrdered): Integer;
begin
  Result := CompareStr(Value, (Other as TTextItem).Value);
end;

generic function Largest<T: TOrdered>(First, Second: T): T;
begin
  if First.CompareTo(Second) >= 0 then
    Result := First
  else
    Result := Second;
end;

var
  FirstNumber, SecondNumber: TIntItem;
  FirstText, SecondText: TTextItem;
begin
  FirstNumber := TIntItem.Create;
  FirstNumber.Value := 7;
  SecondNumber := TIntItem.Create;
  SecondNumber.Value := 12;
  FirstText := TTextItem.Create;
  FirstText.Value := 'apple';
  SecondText := TTextItem.Create;
  SecondText.Value := 'pear';
  try
    WriteLn(specialize Largest<TIntItem>(FirstNumber, SecondNumber).Value);
    WriteLn(specialize Largest<TTextItem>(FirstText, SecondText).Value);
    // specialize Largest<TToken>(A, B); // Compile error: TToken is not TOrdered
  finally
    FirstNumber.Free;
    SecondNumber.Free;
    FirstText.Free;
    SecondText.Free;
  end;
end.
