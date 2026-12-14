program WeakReferences;

{$APPTYPE CONSOLE}

type
  INode = interface
    function Name: string;
  end;

  TNode = class(TInterfacedObject, INode)
  private
    FName: string;
  public
    constructor Create(const AName: string);
    function Name: string;
  end;

  TWeakSlot = class
  public
    [Weak]
    Target: INode;
  end;

constructor TNode.Create(const AName: string);
begin
  inherited Create;
  FName := AName;
end;

function TNode.Name: string;
begin
  Result := FName;
end;

var
  StrongNode, Upgraded: INode;
  WeakSlot: TWeakSlot;
begin
  WeakSlot := TWeakSlot.Create;
  try
    StrongNode := TNode.Create('cache');
    WeakSlot.Target := StrongNode;
    Upgraded := WeakSlot.Target;
    WriteLn('alive: ', Assigned(Upgraded), ' ', Upgraded.Name);
    Upgraded := nil;
    StrongNode := nil;
    Upgraded := WeakSlot.Target;
    WriteLn('reclaimed: ', Upgraded = nil);
  finally
    WeakSlot.Free;
  end;
end.
