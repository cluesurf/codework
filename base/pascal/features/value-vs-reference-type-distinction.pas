{$mode objfpc}{$H+}
program ValueVsReference;

type
  TPointRecord = record
    X: Integer;
  end;

  TPointClass = class
  public
    X: Integer;
  end;

var
  OriginalRecord, CopyRecord: TPointRecord;
  OriginalClass, CopyClass: TPointClass;
begin
  OriginalRecord.X := 1;
  CopyRecord := OriginalRecord;
  CopyRecord.X := 99;

  OriginalClass := TPointClass.Create;
  try
    OriginalClass.X := 1;
    CopyClass := OriginalClass;
    CopyClass.X := 99;
    WriteLn('record: ', OriginalRecord.X, ', ', CopyRecord.X);
    WriteLn('class: ', OriginalClass.X, ', ', CopyClass.X);
  finally
    OriginalClass.Free;
  end;
end.
