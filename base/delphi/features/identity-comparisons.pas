program IdentityComparisons;

{$APPTYPE CONSOLE}

type
  TNode = class
  public
    Value: Integer;
    constructor Create(AValue: Integer);
    function Equals(Obj: TObject): Boolean; override;
  end;

constructor TNode.Create(AValue: Integer);
begin
  Value := AValue;
end;

function TNode.Equals(Obj: TObject): Boolean;
begin
  Result := (Obj is TNode) and (TNode(Obj).Value = Value);
end;

var
  First, Second, Same: TNode;
begin
  First := TNode.Create(1);
  Second := TNode.Create(1);
  Same := First;
  try
    WriteLn('equals(first, second)=', First.Equals(Second));
    WriteLn('sameIdentity(first, same)=', First = Same);
    WriteLn('sameIdentity(first, second)=', First = Second);
  finally
    First.Free;
    Second.Free;
  end;
end.
