{$mode objfpc}{$H+}
unit code;

interface

procedure RunImageProcessing(const InputPpm, OutputPgm: AnsiString; AOutW, AOutH, Workers: SizeInt);

implementation

uses
  SysUtils, Classes, Math;

type
  TStageKind = (skResize, skBlur, skSobel);

var
  InW, InH, OutW, OutH: SizeInt;
  Gray, Resized, Blurred, Edges: array of Double;

const
  GAUSS_WEIGHTS: array[0..4] of Double = (1.0, 4.0, 6.0, 4.0, 1.0);

function ClampInt(V, Lo, Hi: SizeInt): SizeInt; inline;
begin
  if V < Lo then
    Result := Lo
  else if V > Hi then
    Result := Hi
  else
    Result := V;
end;

procedure RunResizeBand(YStart, YEnd: SizeInt);
var
  DY, DX, Y0, Y1, X0, X1, Row0, Row1, OutRow: SizeInt;
  SY, SX, FY, FX, V00, V10, V01, V11: Double;
begin
  for DY := YStart to YEnd - 1 do
  begin
    if OutH > 1 then
      SY := (DY * (InH - 1)) / (OutH - 1)
    else
      SY := 0.0;
    Y0 := Floor(SY);
    Y1 := Min(Y0 + 1, InH - 1);
    FY := SY - Y0;
    Row0 := Y0 * InW;
    Row1 := Y1 * InW;
    OutRow := DY * OutW;
    for DX := 0 to OutW - 1 do
    begin
      if OutW > 1 then
        SX := (DX * (InW - 1)) / (OutW - 1)
      else
        SX := 0.0;
      X0 := Floor(SX);
      X1 := Min(X0 + 1, InW - 1);
      FX := SX - X0;
      V00 := Gray[Row0 + X0];
      V10 := Gray[Row0 + X1];
      V01 := Gray[Row1 + X0];
      V11 := Gray[Row1 + X1];
      Resized[OutRow + DX] :=
        (1.0 - FX) * (1.0 - FY) * V00 +
        FX * (1.0 - FY) * V10 +
        (1.0 - FX) * FY * V01 +
        FX * FY * V11;
    end;
  end;
end;

procedure RunBlurBand(YStart, YEnd: SizeInt);
var
  Y, X, KY, KX, SY, SX, OutRow, SrcRow: SizeInt;
  Acc, WY: Double;
begin
  for Y := YStart to YEnd - 1 do
  begin
    OutRow := Y * OutW;
    for X := 0 to OutW - 1 do
    begin
      Acc := 0.0;
      for KY := -2 to 2 do
      begin
        SY := ClampInt(Y + KY, 0, OutH - 1);
        WY := GAUSS_WEIGHTS[KY + 2];
        SrcRow := SY * OutW;
        for KX := -2 to 2 do
        begin
          SX := ClampInt(X + KX, 0, OutW - 1);
          Acc := Acc + Resized[SrcRow + SX] * WY * GAUSS_WEIGHTS[KX + 2];
        end;
      end;
      Blurred[OutRow + X] := Acc / 256.0;
    end;
  end;
end;

procedure RunSobelBand(YStart, YEnd: SizeInt);
var
  Y, X, YM1, Y0, YP1, XM1, XP1: SizeInt;
  GX, GY: Double;
begin
  for Y := YStart to YEnd - 1 do
  begin
    YM1 := ClampInt(Y - 1, 0, OutH - 1) * OutW;
    Y0 := Y * OutW;
    YP1 := ClampInt(Y + 1, 0, OutH - 1) * OutW;
    for X := 0 to OutW - 1 do
    begin
      XM1 := ClampInt(X - 1, 0, OutW - 1);
      XP1 := ClampInt(X + 1, 0, OutW - 1);
      GX :=
        -Blurred[YM1 + XM1] + Blurred[YM1 + XP1] -
        2.0 * Blurred[Y0 + XM1] + 2.0 * Blurred[Y0 + XP1] -
        Blurred[YP1 + XM1] + Blurred[YP1 + XP1];
      GY :=
        -Blurred[YM1 + XM1] - 2.0 * Blurred[YM1 + X] - Blurred[YM1 + XP1] +
        Blurred[YP1 + XM1] + 2.0 * Blurred[YP1 + X] + Blurred[YP1 + XP1];
      Edges[Y0 + X] := Sqrt(GX * GX + GY * GY);
    end;
  end;
end;

type
  TRowWorker = class(TThread)
  private
    FStage: TStageKind;
    FYStart: SizeInt;
    FYEnd: SizeInt;
  protected
    procedure Execute; override;
  public
    constructor Create(AStage: TStageKind; AYStart, AYEnd: SizeInt);
  end;

constructor TRowWorker.Create(AStage: TStageKind; AYStart, AYEnd: SizeInt);
begin
  inherited Create(True);
  FreeOnTerminate := False;
  FStage := AStage;
  FYStart := AYStart;
  FYEnd := AYEnd;
end;

procedure TRowWorker.Execute;
begin
  case FStage of
    skResize: RunResizeBand(FYStart, FYEnd);
    skBlur: RunBlurBand(FYStart, FYEnd);
    skSobel: RunSobelBand(FYStart, FYEnd);
  end;
end;

procedure RunParallelRows(Stage: TStageKind; Workers: SizeInt);
var
  W, Chunk, T, Y0, Y1, ActiveCount, I: SizeInt;
  Threads: array of TRowWorker;
begin
  W := Min(Workers, OutH);
  if W <= 1 then
  begin
    case Stage of
      skResize: RunResizeBand(0, OutH);
      skBlur: RunBlurBand(0, OutH);
      skSobel: RunSobelBand(0, OutH);
    end;
    Exit;
  end;

  Chunk := (OutH + W - 1) div W;
  SetLength(Threads, W);
  ActiveCount := 0;
  for T := 0 to W - 1 do
  begin
    Y0 := T * Chunk;
    Y1 := Min(OutH, (T + 1) * Chunk);
    if Y0 < Y1 then
    begin
      Threads[ActiveCount] := TRowWorker.Create(Stage, Y0, Y1);
      Threads[ActiveCount].Start;
      Inc(ActiveCount);
    end;
  end;
  for I := 0 to ActiveCount - 1 do
  begin
    Threads[I].WaitFor;
    Threads[I].Free;
  end;
end;

procedure ParseP6Header(const Raw: array of Byte; out Width, Height, DataOffset: SizeInt);
var
  I, Len, TokCount, StartIdx, K, MaxVal: SizeInt;
  Tokens: array[0..3] of AnsiString;
  Tok: AnsiString;
begin
  Len := Length(Raw);
  I := 0;
  TokCount := 0;
  while (TokCount < 4) and (I < Len) do
  begin
    while (I < Len) and ((Raw[I] = 32) or (Raw[I] = 9) or (Raw[I] = 10) or (Raw[I] = 13)) do
      Inc(I);
    if (I < Len) and (Raw[I] = 35) then
    begin
      while (I < Len) and (Raw[I] <> 10) do
        Inc(I);
      Continue;
    end;
    StartIdx := I;
    while (I < Len) and (Raw[I] <> 32) and (Raw[I] <> 9) and (Raw[I] <> 10) and (Raw[I] <> 13) and (Raw[I] <> 35) do
      Inc(I);
    if I > StartIdx then
    begin
      SetLength(Tok, I - StartIdx);
      for K := 0 to I - StartIdx - 1 do
        Tok[K + 1] := Chr(Raw[StartIdx + K]);
      Tokens[TokCount] := Tok;
      Inc(TokCount);
    end;
  end;

  if (TokCount < 4) or (Tokens[0] <> 'P6') then
  begin
    WriteLn(StdErr, 'Invalid P6 PPM header');
    Halt(1);
  end;
  Width := StrToInt(Tokens[1]);
  Height := StrToInt(Tokens[2]);
  MaxVal := StrToInt(Tokens[3]);
  if (Width <= 0) or (Height <= 0) then
  begin
    WriteLn(StdErr, 'Invalid P6 dimensions: ', Width, 'x', Height);
    Halt(1);
  end;
  if MaxVal <> 255 then
  begin
    WriteLn(StdErr, 'Unsupported maxval: ', MaxVal);
    Halt(1);
  end;
  if I >= Len then
  begin
    WriteLn(StdErr, 'Truncated P6 header');
    Halt(1);
  end;
  DataOffset := I + 1;
end;

procedure RunImageProcessing(const InputPpm, OutputPgm: AnsiString; AOutW, AOutH, Workers: SizeInt);
var
  Header: AnsiString;
  FileLen, DataOffset, InCount, OutCount, I, P: SizeInt;
  InStream, OutStream: TFileStream;
  Raw, OutBytes: array of Byte;
  MinV, MaxV, Span, Mean: Double;
  Scaled, ActualMin, ActualMax: Integer;
  ActualSum: Int64;
  FS: TFormatSettings;
begin
  FS := DefaultFormatSettings;
  FS.DecimalSeparator := '.';

  if (AOutW <= 0) or (AOutH <= 0) then
  begin
    WriteLn(StdErr, 'Invalid output dimensions: ', AOutW, 'x', AOutH);
    Halt(1);
  end;

  OutW := AOutW;
  OutH := AOutH;

  InStream := TFileStream.Create(InputPpm, fmOpenRead or fmShareDenyWrite);
  try
    FileLen := InStream.Size;
    SetLength(Raw, FileLen);
    if FileLen > 0 then
      InStream.ReadBuffer(Raw[0], FileLen);
  finally
    InStream.Free;
  end;

  ParseP6Header(Raw, InW, InH, DataOffset);

  InCount := InW * InH;
  if (DataOffset > FileLen) or (Int64(FileLen - DataOffset) < Int64(InCount) * 3) then
  begin
    WriteLn(StdErr, 'Truncated P6 pixel payload');
    Halt(1);
  end;
  SetLength(Gray, InCount);
  for I := 0 to InCount - 1 do
  begin
    P := DataOffset + I * 3;
    Gray[I] := 0.299 * Raw[P] + 0.587 * Raw[P + 1] + 0.114 * Raw[P + 2];
  end;

  OutCount := OutW * OutH;
  SetLength(Resized, OutCount);
  SetLength(Blurred, OutCount);
  SetLength(Edges, OutCount);

  RunParallelRows(skResize, Workers);
  RunParallelRows(skBlur, Workers);
  RunParallelRows(skSobel, Workers);

  MinV := Edges[0];
  MaxV := Edges[0];
  for I := 1 to OutCount - 1 do
  begin
    if Edges[I] < MinV then MinV := Edges[I];
    if Edges[I] > MaxV then MaxV := Edges[I];
  end;

  SetLength(OutBytes, OutCount);
  Span := MaxV - MinV;
  ActualMin := 255;
  ActualMax := 0;
  ActualSum := 0;

  for I := 0 to OutCount - 1 do
  begin
    if Span < 1e-12 then
      Scaled := 0
    else
      Scaled := ClampInt(Floor(((Edges[I] - MinV) * 255.0) / Span + 0.5), 0, 255);
    OutBytes[I] := Byte(Scaled);
    if Scaled < ActualMin then ActualMin := Scaled;
    if Scaled > ActualMax then ActualMax := Scaled;
    Inc(ActualSum, Scaled);
  end;

  Header := 'P5' + #10 + IntToStr(OutW) + ' ' + IntToStr(OutH) + #10 + '255' + #10;
  OutStream := TFileStream.Create(OutputPgm, fmCreate);
  try
    OutStream.WriteBuffer(Header[1], Length(Header));
    if OutCount > 0 then
      OutStream.WriteBuffer(OutBytes[0], OutCount);
  finally
    OutStream.Free;
  end;

  Mean := ActualSum / OutCount;
  WriteLn('dimensions ', OutW, 'x', OutH, ' min ', ActualMin, ' max ', ActualMax,
    ' mean ', Format('%.4f', [Mean], FS), ' sum ', ActualSum);
end;

end.
