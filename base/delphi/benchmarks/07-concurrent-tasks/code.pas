unit code;

{$H+}

interface

procedure RunConcurrentTasks(const BaseUrl, JobsPath: string; Concurrency: SizeInt);

implementation

uses
  ctypes, SysUtils, Classes, SyncObjs, Math,
  Sockets, BaseUnix, NetDB;

type
  TJobSpec = record
    Id: string;
    TimeoutMs: Int64;
  end;

  TOutcomeKind = (okSuccess, okHttpError, okTimeout);

  TJobResult = record
    Id: string;
    Kind: TOutcomeKind;
    Detail: Int64;
  end;

  TSharedState = class
  public
    HostIpNetOrder: cuint32;
    Port: Word;
    BasePath: string;
    HostHeader: string;
    Jobs: array of TJobSpec;
    Results: array of TJobResult;
    NextIndex: SizeInt;
    Lock: TCriticalSection;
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

function TrimAscii(const S: string): string;
var
  L, StartIdx, EndIdx: SizeInt;
begin
  L := Length(S);
  StartIdx := 1;
  while (StartIdx <= L) and (Ord(S[StartIdx]) <= 32) do
    Inc(StartIdx);
  EndIdx := L;
  while (EndIdx >= StartIdx) and (Ord(S[EndIdx]) <= 32) do
    Dec(EndIdx);
  if StartIdx > EndIdx then
    Result := ''
  else
    Result := Copy(S, StartIdx, EndIdx - StartIdx + 1);
end;

function PercentEncode(const Src: string): string;
const
  Hex: PChar = '0123456789ABCDEF';
var
  I: SizeInt;
  C: Byte;
begin
  Result := '';
  for I := 1 to Length(Src) do
  begin
    C := Ord(Src[I]);
    if ((C >= Ord('A')) and (C <= Ord('Z'))) or
       ((C >= Ord('a')) and (C <= Ord('z'))) or
       ((C >= Ord('0')) and (C <= Ord('9'))) or
       (C = Ord('-')) or (C = Ord('_')) or (C = Ord('.')) or (C = Ord('~')) then
      Result := Result + Chr(C)
    else
      Result := Result + '%' + Hex[C shr 4] + Hex[C and $0F];
  end;
end;

function ParseIpv4Host(const Host: string; out IpNetOrder: cuint32): Boolean;
var
  Parts: array[0..3] of Integer;
  Idx, PartIdx, Val, Digits: Integer;
  C: Char;
  HostEntry: THostEntry;
  WorkHost: string;
begin
  WorkHost := Host;
  if WorkHost = 'localhost' then
    WorkHost := '127.0.0.1';

  PartIdx := 0;
  Idx := 1;
  while (Idx <= Length(WorkHost)) and (PartIdx < 4) do
  begin
    Val := 0;
    Digits := 0;
    while (Idx <= Length(WorkHost)) and (WorkHost[Idx] <> '.') do
    begin
      C := WorkHost[Idx];
      if (C < '0') or (C > '9') then
      begin
        Digits := -1;
        Break;
      end;
      Val := Val * 10 + (Ord(C) - Ord('0'));
      Inc(Digits);
      Inc(Idx);
    end;
    if (Digits <= 0) or (Val > 255) then
    begin
      PartIdx := -1;
      Break;
    end;
    Parts[PartIdx] := Val;
    Inc(PartIdx);
    if Idx <= Length(WorkHost) then
    begin
      if (WorkHost[Idx] <> '.') or (PartIdx = 4) then
      begin
        PartIdx := -1;
        Break;
      end;
      Inc(Idx);
    end;
  end;

  if PartIdx = 4 then
  begin
    IpNetOrder := htonl((cuint32(Parts[0]) shl 24) or (cuint32(Parts[1]) shl 16) or
                        (cuint32(Parts[2]) shl 8) or cuint32(Parts[3]));
    Exit(True);
  end;

  if GetHostByName(WorkHost, HostEntry) then
  begin
    IpNetOrder := htonl(HostEntry.Addr.s_addr);
    Exit(True);
  end;
  Result := False;
end;

procedure ParseBaseUrl(const BaseUrl: string; out Host: string; out Port: Word; out BasePath, HostHeader: string);
var
  Work, Authority, PortStr, RawPath: string;
  SlashPos, ColonPos: SizeInt;
begin
  Work := BaseUrl;
  if Copy(Work, 1, 7) = 'http://' then
    Delete(Work, 1, 7);
  SlashPos := Pos('/', Work);
  if SlashPos > 0 then
  begin
    Authority := Copy(Work, 1, SlashPos - 1);
    RawPath := Copy(Work, SlashPos, Length(Work) - SlashPos + 1);
    while (Length(RawPath) > 0) and (RawPath[Length(RawPath)] = '/') do
      SetLength(RawPath, Length(RawPath) - 1);
    BasePath := RawPath;
  end
  else
  begin
    Authority := Work;
    BasePath := '';
  end;

  ColonPos := Pos(':', Authority);
  if ColonPos > 0 then
  begin
    Host := Copy(Authority, 1, ColonPos - 1);
    PortStr := Copy(Authority, ColonPos + 1, Length(Authority) - ColonPos);
    Port := Word(StrToIntDef(PortStr, 80));
    HostHeader := Authority;
  end
  else
  begin
    Host := Authority;
    Port := 80;
    HostHeader := Host;
  end;
end;

function DecodeChunked(const Raw: AnsiString; out Decoded: AnsiString): Boolean;
var
  P, Len, CrlfPos, SemiPos, ChunkSize: SizeInt;
  SizeLine: string;
  ErrCode: Integer;
begin
  Decoded := '';
  P := 1;
  Len := Length(Raw);
  while P <= Len do
  begin
    CrlfPos := P;
    while (CrlfPos + 1 <= Len) and not ((Raw[CrlfPos] = #13) and (Raw[CrlfPos + 1] = #10)) do
      Inc(CrlfPos);
    if CrlfPos + 1 > Len then
      Exit(False);

    SizeLine := Copy(Raw, P, CrlfPos - P);
    SemiPos := Pos(';', SizeLine);
    if SemiPos > 0 then
      SizeLine := Copy(SizeLine, 1, SemiPos - 1);
    SizeLine := TrimAscii(SizeLine);
    if SizeLine = '' then
      Exit(False);
    Val('$' + SizeLine, ChunkSize, ErrCode);
    if ErrCode <> 0 then
      Exit(False);

    P := CrlfPos + 2;
    if ChunkSize = 0 then
      Exit(True);
    if P + ChunkSize - 1 > Len then
      Exit(False);

    Decoded := Decoded + Copy(Raw, P, ChunkSize);
    Inc(P, ChunkSize);
    if (P + 1 <= Len) and (Raw[P] = #13) and (Raw[P + 1] = #10) then
      Inc(P, 2);
  end;
  Result := True;
end;

function WaitSocketReady(Sock: cint; ForWrite: Boolean; DeadlineMs: QWord): Boolean;
var
  FDS: TFDSet;
  TV: TTimeVal;
  NowMs: QWord;
  RemMs: Int64;
  Rc: cint;
begin
  while True do
  begin
    NowMs := GetTickCount64;
    if NowMs >= DeadlineMs then
      Exit(False);
    RemMs := Int64(DeadlineMs - NowMs);
    fpFD_ZERO(FDS);
    fpFD_SET(Sock, FDS);
    TV.tv_sec := RemMs div 1000;
    TV.tv_usec := (RemMs mod 1000) * 1000;
    if ForWrite then
      Rc := fpSelect(Sock + 1, nil, @FDS, nil, @TV)
    else
      Rc := fpSelect(Sock + 1, @FDS, nil, nil, @TV);
    if Rc > 0 then
      Exit(True);
    if (Rc < 0) and (fpGetErrno = ESysEINTR) then
      Continue;
    Exit(False);
  end;
end;

function ExecuteJob(Shared: TSharedState; const Job: TJobSpec): TJobResult;
var
  Sock: cint;
  Flags, Rc, Err, SockErr: cint;
  SockErrLen: TSockLen;
  Addr: TInetSockAddr;
  DeadlineMs: QWord;
  Req, Resp, Headers, LowerHdr, Body, DecodedBody, StatusLine, BodyTrim: AnsiString;
  Sent, TotalLen, HdrEnd, BodyStart, Sp1, Sp2, LineEnd: SizeInt;
  N: TSSize;
  Buf: array[0..4095] of Char;
  StatusCode: Integer;
  ValNum: Int64;
  ValCode: Integer;
begin
  Result.Id := Job.Id;
  Result.Kind := okTimeout;
  Result.Detail := 0;

  DeadlineMs := GetTickCount64 + QWord(Max(1, Job.TimeoutMs));
  Sock := fpSocket(AF_INET, SOCK_STREAM, 0);
  if Sock < 0 then
    Exit;

  try
    Flags := fpFcntl(Sock, F_GETFL, 0);
    if Flags >= 0 then
      fpFcntl(Sock, F_SETFL, Flags or O_NONBLOCK);

    FillChar(Addr, SizeOf(Addr), 0);
    Addr.sin_family := AF_INET;
    Addr.sin_port := htons(Shared.Port);
    Addr.sin_addr.s_addr := Shared.HostIpNetOrder;

    Rc := fpConnect(Sock, @Addr, SizeOf(Addr));
    if Rc <> 0 then
    begin
      Err := fpGetErrno;
      if Err <> ESysEINPROGRESS then
        Exit;
      if not WaitSocketReady(Sock, True, DeadlineMs) then
        Exit;
      SockErr := 0;
      SockErrLen := SizeOf(SockErr);
      if (fpGetSockOpt(Sock, SOL_SOCKET, SO_ERROR, @SockErr, @SockErrLen) <> 0) or (SockErr <> 0) then
        Exit;
    end;

    Req := 'GET ' + Shared.BasePath + '/job/' + PercentEncode(Job.Id) + ' HTTP/1.1'#13#10 +
           'Host: ' + Shared.HostHeader + #13#10 +
           'Connection: close'#13#10#13#10;
    Sent := 0;
    TotalLen := Length(Req);
    while Sent < TotalLen do
    begin
      N := fpSend(Sock, @Req[Sent + 1], TotalLen - Sent, 0);
      if N > 0 then
        Inc(Sent, N)
      else if N < 0 then
      begin
        Err := fpGetErrno;
        if Err = ESysEINTR then
          Continue
        else if (Err = ESysEAGAIN) or (Err = ESysEWOULDBLOCK) then
        begin
          if not WaitSocketReady(Sock, True, DeadlineMs) then
            Exit;
        end
        else
          Exit;
      end
      else
        Exit;
    end;

    Resp := '';
    while True do
    begin
      N := fpRecv(Sock, @Buf[0], SizeOf(Buf), 0);
      if N > 0 then
      begin
        SetLength(Resp, Length(Resp) + N);
        Move(Buf[0], Resp[Length(Resp) - N + 1], N);
      end
      else if N = 0 then
        Break
      else
      begin
        Err := fpGetErrno;
        if Err = ESysEINTR then
          Continue
        else if (Err = ESysEAGAIN) or (Err = ESysEWOULDBLOCK) then
        begin
          if not WaitSocketReady(Sock, False, DeadlineMs) then
            Exit;
        end
        else
          Exit;
      end;
    end;
  finally
    CloseSocket(Sock);
  end;

  HdrEnd := Pos(#13#10#13#10, Resp);
  if HdrEnd > 0 then
    BodyStart := HdrEnd + 4
  else
  begin
    HdrEnd := Pos(#10#10, Resp);
    if HdrEnd = 0 then
      Exit;
    BodyStart := HdrEnd + 2;
  end;

  Headers := Copy(Resp, 1, HdrEnd - 1);
  LineEnd := Pos(#10, Headers);
  if LineEnd > 0 then
    StatusLine := Copy(Headers, 1, LineEnd - 1)
  else
    StatusLine := Headers;

  Sp1 := Pos(' ', StatusLine);
  if Sp1 = 0 then
    Exit;
  while (Sp1 <= Length(StatusLine)) and (StatusLine[Sp1] = ' ') do
    Inc(Sp1);
  Sp2 := Sp1;
  while (Sp2 <= Length(StatusLine)) and (StatusLine[Sp2] >= '0') and (StatusLine[Sp2] <= '9') do
    Inc(Sp2);
  if Sp2 = Sp1 then
    Exit;

  StatusCode := StrToIntDef(Copy(StatusLine, Sp1, Sp2 - Sp1), 0);
  if StatusCode <= 0 then
    Exit;

  if StatusCode <> 200 then
  begin
    Result.Kind := okHttpError;
    Result.Detail := StatusCode;
    Exit;
  end;

  Body := Copy(Resp, BodyStart, Length(Resp) - BodyStart + 1);
  LowerHdr := LowerCase(Headers);
  if (Pos('transfer-encoding:', LowerHdr) > 0) and (Pos('chunked', LowerHdr) > 0) then
  begin
    if not DecodeChunked(Body, DecodedBody) then
      Exit;
    Body := DecodedBody;
  end;

  BodyTrim := TrimAscii(Body);
  if BodyTrim = '' then
    Exit;
  Val(BodyTrim, ValNum, ValCode);
  if ValCode <> 0 then
    Exit;

  Result.Kind := okSuccess;
  Result.Detail := ValNum;
end;

constructor TJobWorker.Create(AShared: TSharedState);
begin
  FShared := AShared;
  FreeOnTerminate := False;
  inherited Create(False);
end;

procedure TJobWorker.Execute;
var
  Idx: SizeInt;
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

    FShared.Results[Idx] := ExecuteJob(FShared, FShared.Jobs[Idx]);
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
    while Arr[I].Id < Pivot.Id do Inc(I);
    while Arr[J].Id > Pivot.Id do Dec(J);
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

procedure RunConcurrentTasks(const BaseUrl, JobsPath: string; Concurrency: SizeInt);
var
  Host, BasePath, HostHeader, Line, IdPart, TimeoutPart: string;
  Port: Word;
  IpNetOrder: cuint32;
  JobCount, WorkerCount, I, SpPos: SizeInt;
  Lines: TStringList;
  Shared: TSharedState;
  Workers: array of TJobWorker;
  Completed, Failed, Checksum: Int64;
begin
  ParseBaseUrl(BaseUrl, Host, Port, BasePath, HostHeader);
  if not ParseIpv4Host(Host, IpNetOrder) then
  begin
    WriteLn(ErrOutput, 'Failed to resolve host: ', Host);
    Halt(1);
  end;

  Shared := TSharedState.Create;
  try
    Shared.HostIpNetOrder := IpNetOrder;
    Shared.Port := Port;
    Shared.BasePath := BasePath;
    Shared.HostHeader := HostHeader;

    Lines := TStringList.Create;
    try
      Lines.LoadFromFile(JobsPath);
      JobCount := 0;
      for I := 0 to Lines.Count - 1 do
      begin
        Line := TrimAscii(Lines[I]);
        if (Line = '') or (Line[1] = '#') then
          Continue;
        SpPos := 1;
        while (SpPos <= Length(Line)) and (Ord(Line[SpPos]) > 32) do
          Inc(SpPos);
        IdPart := Copy(Line, 1, SpPos - 1);
        while (SpPos <= Length(Line)) and (Ord(Line[SpPos]) <= 32) do
          Inc(SpPos);
        if SpPos <= Length(Line) then
        begin
          TimeoutPart := Copy(Line, SpPos, Length(Line) - SpPos + 1);
          SetLength(Shared.Jobs, JobCount + 1);
          Shared.Jobs[JobCount].Id := IdPart;
          Shared.Jobs[JobCount].TimeoutMs := StrToInt64Def(TimeoutPart, 1000);
          Inc(JobCount);
        end;
      end;
    finally
      Lines.Free;
    end;

    SetLength(Shared.Results, JobCount);
    if JobCount > 0 then
    begin
      WorkerCount := Min(Concurrency, JobCount);
      SetLength(Workers, WorkerCount);
      for I := 0 to WorkerCount - 1 do
        Workers[I] := TJobWorker.Create(Shared);
      for I := 0 to WorkerCount - 1 do
      begin
        Workers[I].WaitFor;
        Workers[I].Free;
      end;
      QuickSortResults(Shared.Results, 0, JobCount - 1);
    end;

    Completed := 0;
    Failed := 0;
    Checksum := 0;
    for I := 0 to JobCount - 1 do
    begin
      case Shared.Results[I].Kind of
        okSuccess:
          begin
            Inc(Completed);
            Inc(Checksum, Shared.Results[I].Detail);
            WriteLn(Shared.Results[I].Id, ' ok ', Shared.Results[I].Detail);
          end;
        okHttpError:
          begin
            Inc(Failed);
            WriteLn(Shared.Results[I].Id, ' http_error ', Shared.Results[I].Detail);
          end;
        okTimeout:
          begin
            Inc(Failed);
            WriteLn(Shared.Results[I].Id, ' timeout');
          end;
      end;
    end;
    WriteLn('completed ', Completed, ' failed ', Failed, ' checksum ', Checksum);
  finally
    Shared.Free;
  end;
end;

end.
