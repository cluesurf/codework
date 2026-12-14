program ValueVsReference;

{$APPTYPE CONSOLE}

type
  TPointStruct = record
    X: Integer;
  end;

  TPointClass = class
  public
    X: Integer;
    constructor Create(AX: Integer);
  end;

constructor TPointClass.Create(AX: Integer);
begin
  X := AX;
end;

var
  OriginalStruct, CopyStruct: TPointStruct;
  OriginalClass, CopyClass: TPointClass;
begin
  OriginalStruct.X := 1;
  CopyStruct := OriginalStruct;
  CopyStruct.X := 99;
  WriteLn('struct: ', OriginalStruct.X, ' ', CopyStruct.X);

  OriginalClass := TPointClass.Create(1);
  try
    CopyClass := OriginalClass;
    CopyClass.X := 99;
    WriteLn('class: ', OriginalClass.X, ' ', CopyClass.X);
  finally
    OriginalClass.Free;
  end;
end.
