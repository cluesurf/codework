program AutomaticReferenceCounting;

{$APPTYPE CONSOLE}

uses
  System.Classes;

type
  ITrackedBuffer = interface
    function Name: string;
  end;

  TTrackedBuffer = class(TInterfacedObject, ITrackedBuffer)
  private
    FLabel: string;
    FLog: TStringList;
  public
    constructor Create(const ALabel: string; ALog: TStringList);
    destructor Destroy; override;
    function Name: string;
  end;

constructor TTrackedBuffer.Create(const ALabel: string; ALog: TStringList);
begin
  inherited Create;
  FLabel := ALabel;
  FLog := ALog;
end;

destructor TTrackedBuffer.Destroy;
begin
  FLog.Add('deinit:' + FLabel);
  inherited Destroy;
end;

function TTrackedBuffer.Name: string;
begin
  Result := FLabel;
end;

var
  Log: TStringList;
  First, Second: ITrackedBuffer;
begin
  Log := TStringList.Create;
  try
    First := TTrackedBuffer.Create('alpha', Log);
    Second := First;
    First := nil;
    WriteLn('after first cleared: ', Log.Count);
    Second := nil;
    WriteLn('after second cleared: ', Log.CommaText);
  finally
    Log.Free;
  end;
end.
