{$mode objfpc}{$H+}
program ConcurrentTasks;

uses
  {$IFDEF UNIX}cthreads,{$ENDIF}
  SysUtils, Classes, Math, SyncObjs, fphttpclient;

type
  TJobSpec = record
    Id: AnsiString;
    TimeoutMs: Integer;
  end;

  TOutcomeKind = (okSuccess, okHttpError, okTimeout);

  TJobResult = record
    Id: AnsiString;
    Kind: TOutcomeKind;
    Detail: Int64;
  end;

  TSharedState = class
  public
    BaseUrl: AnsiString;
    Jobs: array of TJobSpec;
    Results: array of TJobResult;
    Lock: TCriticalSection;
    NextIndex: SizeInt;
    constructor Create;
    destructor Destroy; override;
  end;

  TJobWorker = class(TThread)
  private
    FShared: TSharedState;
  protected
    procedure Execute; override;
  public
    constructor Create(AShared: TSharedState);
  end;

constructor TSharedState.Create;
begin
  inherited Create;
  Lock := TCriticalSection.Create;
  NextIndex := 0;
end;

destructor TSharedState.Destroy;
begin
  Lock.Free;
  inherited Destroy;
end;

constructor TJobWorker.Create(AShared: TSharedState);
begin
  inherited Create(True);
  FreeOnTerminate := False;
  FShared := AShared;
end;

procedure TJobWorker.Execute;
var
  Idx: SizeInt;
  Client: TFPHTTPClient;
  RespStream: TStringStream;
  Url: AnsiString;
  StatusCode: Integer;
  Val: Int64;
begin
  while True do
  begin
    FShared.Lock.Acquire;
    try
      Idx := FShared.NextIndex;
      if Idx < Length(FShared.Jobs) then
        Inc(FShared.NextIndex);
    finally
      FShared.Lock.Release;
    end;

    if Idx >= Length(FShared.Jobs) then
      Break;

    FShared.Results[Idx].Id := FShared.Jobs[Idx].Id;
    FShared.Results[Idx].Kind := okTimeout;
    FShared.Results[Idx].Detail := 0;

    Client := TFPHTTPClient.Create(nil);
    RespStream := TStringStream.Create('');
    try
      Client.IOTimeout := Max(1, FShared.Jobs[Idx].TimeoutMs);
      Url := FShared.BaseUrl + '/job/' + EncodeURLElement(FShared.Jobs[Idx].Id);
      try
        Client.HTTPMethod('GET', Url, RespStream, []);
        StatusCode := Client.ResponseStatusCode;
        if StatusCode <= 0 then
          FShared.Results[Idx].Kind := okTimeout
        else if StatusCode <> 200 then
        begin
          FShared.Results[Idx].Kind := okHttpError;
          FShared.Results[Idx].Detail := StatusCode;
        end
        else if TryStrToInt64(Trim(RespStream.DataString), Val) then
        begin
          FShared.Results[Idx].Kind := okSuccess;
          FShared.Results[Idx].Detail := Val;
        end
        else
          FShared.Results[Idx].Kind := okTimeout;
      except
        on E: Exception do
          FShared.Results[Idx].Kind := okTimeout;
      end;
    finally
      RespStream.Free;
      Client.Free;
    end;
  end;
end;

procedure QuickSortResults(var Arr: array of TJobResult; Lo, Hi: SizeInt);
var
  I, J: SizeInt;
  Pivot, Tmp: TJobResult;
begin
  I := Lo;
  J := Hi;
  Pivot := Arr[(Lo + Hi) div 2];
  repeat
    while CompareStr(Arr[I].Id, Pivot.Id) < 0 do Inc(I);
    while CompareStr(Pivot.Id, Arr[J].Id) < 0 do Dec(J);
    if I <= J then
    begin
      Tmp := Arr[I];
      Arr[I] := Arr[J];
      Arr[J] := Tmp;
      Inc(I);
      Dec(J);
    end;
  until I > J;
  if Lo < J then QuickSortResults(Arr, Lo, J);
  if I < Hi then QuickSortResults(Arr, I, Hi);
end;

function SplitWhitespace(const Line: AnsiString; out Part1, Part2: AnsiString): Boolean;
var
  I, Len, Start1, End1, Start2, End2: SizeInt;
begin
  Len := Length(Line);
  I := 1;
  while (I <= Len) and (Line[I] <= ' ') do Inc(I);
  Start1 := I;
  while (I <= Len) and (Line[I] > ' ') do Inc(I);
  End1 := I;
  while (I <= Len) and (Line[I] <= ' ') do Inc(I);
  Start2 := I;
  while (I <= Len) and (Line[I] > ' ') do Inc(I);
  End2 := I;
  if (End1 > Start1) and (End2 > Start2) then
  begin
    Part1 := Copy(Line, Start1, End1 - Start1);
    Part2 := Copy(Line, Start2, End2 - Start2);
    Result := True;
  end
  else
    Result := False;
end;

var
  BaseUrl, JobsPath, Line, IdPart, TimeoutPart: AnsiString;
  Concurrency, JobCount, WorkerCount, I: SizeInt;
  Lines: TStringList;
  Shared: TSharedState;
  Workers: array of TJobWorker;
  OkCount, FailCount, Checksum: Int64;
begin
  if ParamCount < 3 then
  begin
    WriteLn(StdErr, 'Usage: program <base_url> <jobs_file> <concurrency>');
    Halt(1);
  end;

  BaseUrl := ParamStr(1);
  while (Length(BaseUrl) > 0) and (BaseUrl[Length(BaseUrl)] = '/') do
    SetLength(BaseUrl, Length(BaseUrl) - 1);
  JobsPath := ParamStr(2);
  Concurrency := Max(1, StrToIntDef(ParamStr(3), 1));

  Shared := TSharedState.Create;
  Lines := TStringList.Create;
  try
    Shared.BaseUrl := BaseUrl;
    Lines.LoadFromFile(JobsPath);
    JobCount := 0;
    for I := 0 to Lines.Count - 1 do
    begin
      Line := Trim(Lines[I]);
      if (Line = '') or (Line[1] = '#') then
        Continue;
      if SplitWhitespace(Line, IdPart, TimeoutPart) then
      begin
        SetLength(Shared.Jobs, JobCount + 1);
        Shared.Jobs[JobCount].Id := IdPart;
        Shared.Jobs[JobCount].TimeoutMs := StrToIntDef(TimeoutPart, 100);
        Inc(JobCount);
      end;
    end;

    if JobCount > 0 then
    begin
      SetLength(Shared.Results, JobCount);
      WorkerCount := Min(Concurrency, JobCount);
      SetLength(Workers, WorkerCount);
      for I := 0 to WorkerCount - 1 do
      begin
        Workers[I] := TJobWorker.Create(Shared);
        Workers[I].Start;
      end;
      for I := 0 to WorkerCount - 1 do
      begin
        Workers[I].WaitFor;
        Workers[I].Free;
      end;
      if JobCount > 1 then
        QuickSortResults(Shared.Results, 0, JobCount - 1);
    end;

    OkCount := 0;
    FailCount := 0;
    Checksum := 0;
    for I := 0 to JobCount - 1 do
    begin
      case Shared.Results[I].Kind of
        okSuccess:
          begin
            Inc(OkCount);
            Inc(Checksum, Shared.Results[I].Detail);
            WriteLn(Shared.Results[I].Id, ' ok ', Shared.Results[I].Detail);
          end;
        okHttpError:
          begin
            Inc(FailCount);
            WriteLn(Shared.Results[I].Id, ' http_error ', Shared.Results[I].Detail);
          end;
        okTimeout:
          begin
            Inc(FailCount);
            WriteLn(Shared.Results[I].Id, ' timeout');
          end;
      end;
    end;
    WriteLn('completed ', OkCount, ' failed ', FailCount, ' checksum ', Checksum);
  finally
    Lines.Free;
    Shared.Free;
  end;
end.
