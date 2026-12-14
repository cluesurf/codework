program ImageProcessing;

{$APPTYPE CONSOLE}
{$H+}

uses
  {$IFDEF UNIX}cthreads,{$ENDIF}
  SysUtils, Classes, Math;

type
  TStageKind = (skResize, skBlur, skSobel);
  TDoubleArray = array of Double;

  TImageStageData = class
  public
    Src: TDoubleArray;
    Dst: TDoubleArray;
    InW, InH, OutW, OutH: SizeInt;
  end;

  TStageWorker = class(TThread)
  private
    FKind: TStageKind;
    FData: TImageStageData;
    FYStart, FYEnd: SizeInt;
  public
    LocalMin: Double;
    LocalMax: Double;
    constructor Create(AKind: TStageKind; AData: TImageStageData; AYStart, AYEnd: SizeInt);
  protected
    procedure Execute; override;
  end;

function ClampIndex(V, Lo, Hi: SizeInt): SizeInt;
begin
  if V < Lo then Exit(Lo);
  if V > Hi then Exit(Hi);
  Result := V;
end;

procedure RunResizeRange(Data: TImageStageData; YStart, YEnd: SizeInt);
var
  DY, DX, Y0, Y1, X0, X1, Y0Row, Y1Row, OutRow: SizeInt;
  SY, SX, FY, FX, V00, V10, V01, V11: Double;
begin
  for DY := YStart to YEnd - 1 do
  begin
    if Data.OutH > 1 then
      SY := (DY * (Data.InH - 1)) / (Data.OutH - 1)
    else
      SY := 0.0;
    Y0 := Trunc(SY);
    Y1 := Min(Y0 + 1, Data.InH - 1);
    FY := SY - Y0;
    Y0Row := Y0 * Data.InW;
    Y1Row := Y1 * Data.InW;
    OutRow := DY * Data.OutW;
    for DX := 0 to Data.OutW - 1 do
    begin
      if Data.OutW > 1 then
        SX := (DX * (Data.InW - 1)) / (Data.OutW - 1)
      else
        SX := 0.0;
      X0 := Trunc(SX);
      X1 := Min(X0 + 1, Data.InW - 1);
      FX := SX - X0;
      V00 := Data.Src[Y0Row + X0];
      V10 := Data.Src[Y0Row + X1];
      V01 := Data.Src[Y1Row + X0];
      V11 := Data.Src[Y1Row + X1];
      Data.Dst[OutRow + DX] :=
        (1.0 - FX) * (1.0 - FY) * V00 +
        FX * (1.0 - FY) * V10 +
        (1.0 - FX) * FY * V01 +
        FX * FY * V11;
    end;
  end;
end;

procedure RunBlurRange(Data: TImageStageData; YStart, YEnd: SizeInt);
const
  Weights: array[0..4] of Double = (1.0, 4.0, 6.0, 4.0, 1.0);
var
  Y, X, KY, KX, SY, SX, OutRow, SrcRow, MaxX, MaxY: SizeInt;
  Acc, WY: Double;
begin
  MaxX := Data.OutW - 1;
  MaxY := Data.OutH - 1;
  for Y := YStart to YEnd - 1 do
  begin
    OutRow := Y * Data.OutW;
    for X := 0 to Data.OutW - 1 do
    begin
      Acc := 0.0;
      for KY := -2 to 2 do
      begin
        SY := ClampIndex(Y + KY, 0, MaxY);
        WY := Weights[KY + 2];
        SrcRow := SY * Data.OutW;
        for KX := -2 to 2 do
        begin
          SX := ClampIndex(X + KX, 0, MaxX);
          Acc := Acc + Data.Src[SrcRow + SX] * WY * Weights[KX + 2];
        end;
      end;
      Data.Dst[OutRow + X] := Acc / 256.0;
    end;
  end;
end;

procedure RunSobelRange(Data: TImageStageData; YStart, YEnd: SizeInt; out OutMin, OutMax: Double);
var
  Y, X, YM1, Y0, YP1, XM1, XP1, MaxX, MaxY: SizeInt;
  GX, GY, Mag: Double;
begin
  MaxX := Data.OutW - 1;
  MaxY := Data.OutH - 1;
  OutMin := Infinity;
  OutMax := NegInfinity;
  for Y := YStart to YEnd - 1 do
  begin
    YM1 := ClampIndex(Y - 1, 0, MaxY) * Data.OutW;
    Y0 := Y * Data.OutW;
    YP1 := ClampIndex(Y + 1, 0, MaxY) * Data.OutW;
    for X := 0 to Data.OutW - 1 do
    begin
      XM1 := ClampIndex(X - 1, 0, MaxX);
      XP1 := ClampIndex(X + 1, 0, MaxX);
      GX :=
        -Data.Src[YM1 + XM1] + Data.Src[YM1 + XP1] -
        2.0 * Data.Src[Y0 + XM1] + 2.0 * Data.Src[Y0 + XP1] -
        Data.Src[YP1 + XM1] + Data.Src[YP1 + XP1];
      GY :=
        -Data.Src[YM1 + XM1] - 2.0 * Data.Src[YM1 + X] - Data.Src[YM1 + XP1] +
        Data.Src[YP1 + XM1] + 2.0 * Data.Src[YP1 + X] + Data.Src[YP1 + XP1];
      Mag := Hypot(GX, GY);
      Data.Dst[Y0 + X] := Mag;
      if Mag < OutMin then OutMin := Mag;
      if Mag > OutMax then OutMax := Mag;
    end;
  end;
end;

constructor TStageWorker.Create(AKind: TStageKind; AData: TImageStageData; AYStart, AYEnd: SizeInt);
begin
  FKind := AKind;
  FData := AData;
  FYStart := AYStart;
  FYEnd := AYEnd;
  LocalMin := Infinity;
  LocalMax := NegInfinity;
  FreeOnTerminate := False;
  inherited Create(False);
end;

procedure TStageWorker.Execute;
begin
  case FKind of
    skResize: RunResizeRange(FData, FYStart, FYEnd);
    skBlur: RunBlurRange(FData, FYStart, FYEnd);
    skSobel: RunSobelRange(FData, FYStart, FYEnd, LocalMin, LocalMax);
  end;
end;

procedure ExecuteStage(Kind: TStageKind; Data: TImageStageData; WorkerCount: SizeInt;
  out GlobalMin, GlobalMax: Double);
var
  ActualWorkers, BaseRows, ExtraRows, CurY, YEnd, I: SizeInt;
  Threads: array of TStageWorker;
begin
  GlobalMin := Infinity;
  GlobalMax := NegInfinity;
  ActualWorkers := Min(WorkerCount, Data.OutH);
  if ActualWorkers <= 1 then
  begin
    case Kind of
      skResize: RunResizeRange(Data, 0, Data.OutH);
      skBlur: RunBlurRange(Data, 0, Data.OutH);
      skSobel: RunSobelRange(Data, 0, Data.OutH, GlobalMin, GlobalMax);
    end;
    Exit;
  end;

  SetLength(Threads, ActualWorkers);
  BaseRows := Data.OutH div ActualWorkers;
  ExtraRows := Data.OutH mod ActualWorkers;
  CurY := 0;
  for I := 0 to ActualWorkers - 1 do
  begin
    YEnd := CurY + BaseRows;
    if I < ExtraRows then
      Inc(YEnd);
    Threads[I] := TStageWorker.Create(Kind, Data, CurY, YEnd);
    CurY := YEnd;
  end;

  for I := 0 to ActualWorkers - 1 do
  begin
    Threads[I].WaitFor;
    if Kind = skSobel then
    begin
      if Threads[I].LocalMin < GlobalMin then GlobalMin := Threads[I].LocalMin;
      if Threads[I].LocalMax > GlobalMax then GlobalMax := Threads[I].LocalMax;
    end;
    Threads[I].Free;
  end;
end;

procedure ParseP6Header(const Raw: TBytes; out InW, InH, DataOffset: SizeInt);
var
  I, Len, StartIdx, TokCount, MaxVal: SizeInt;
  Tokens: array[0..3] of string;
  S: string;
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
      SetString(S, PAnsiChar(@Raw[StartIdx]), I - StartIdx);
      Tokens[TokCount] := S;
      Inc(TokCount);
    end;
  end;

  if (TokCount < 4) or (Tokens[0] <> 'P6') then
  begin
    WriteLn(ErrOutput, 'Invalid P6 PPM header');
    Halt(1);
  end;
  InW := StrToInt(Tokens[1]);
  InH := StrToInt(Tokens[2]);
  MaxVal := StrToInt(Tokens[3]);
  if MaxVal <> 255 then
  begin
    WriteLn(ErrOutput, 'Unsupported maxval: ', MaxVal);
    Halt(1);
  end;
  DataOffset := I + 1;
end;

var
  InputPath, OutputPath, HeaderStr: string;
  OutW, OutH, Workers, InW, InH, DataOffset, InCount, OutCount, I, P: SizeInt;
  Raw: TBytes;
  InStream, OutStream: TFileStream;
  Stage: TImageStageData;
  GrayBuf, ResizedBuf, BlurredBuf, EdgeBuf: TDoubleArray;
  OutPixels: TBytes;
  MinV, MaxV, Span, MeanVal: Double;
  Scaled: Int64;
  Px, MinU8, MaxU8: Byte;
  SumU8: Int64;
begin
  if ParamCount < 4 then
  begin
    WriteLn(ErrOutput, 'Usage: main <input_ppm> <output_pgm> <out_width> <out_height> [workers]');
    Halt(1);
  end;

  DefaultFormatSettings.DecimalSeparator := '.';
  InputPath := ParamStr(1);
  OutputPath := ParamStr(2);
  OutW := StrToInt(ParamStr(3));
  OutH := StrToInt(ParamStr(4));
  Workers := 1;
  if ParamCount >= 5 then
    Workers := Max(1, StrToIntDef(ParamStr(5), 1));

  if (OutW <= 0) or (OutH <= 0) then
  begin
    WriteLn(ErrOutput, 'Invalid output dimensions');
    Halt(1);
  end;

  InStream := TFileStream.Create(InputPath, fmOpenRead or fmShareDenyWrite);
  try
    SetLength(Raw, InStream.Size);
    if InStream.Size > 0 then
      InStream.ReadBuffer(Raw[0], InStream.Size);
  finally
    InStream.Free;
  end;

  ParseP6Header(Raw, InW, InH, DataOffset);
  InCount := InW * InH;
  if Length(Raw) < DataOffset + InCount * 3 then
  begin
    WriteLn(ErrOutput, 'Truncated P6 pixel payload');
    Halt(1);
  end;

  SetLength(GrayBuf, InCount);
  for I := 0 to InCount - 1 do
  begin
    P := DataOffset + I * 3;
    GrayBuf[I] := 0.299 * Raw[P] + 0.587 * Raw[P + 1] + 0.114 * Raw[P + 2];
  end;

  OutCount := OutW * OutH;
  SetLength(ResizedBuf, OutCount);
  SetLength(BlurredBuf, OutCount);
  SetLength(EdgeBuf, OutCount);

  Stage := TImageStageData.Create;
  try
    Stage.InW := InW;
    Stage.InH := InH;
    Stage.OutW := OutW;
    Stage.OutH := OutH;

    Stage.Src := GrayBuf;
    Stage.Dst := ResizedBuf;
    ExecuteStage(skResize, Stage, Workers, MinV, MaxV);

    Stage.Src := ResizedBuf;
    Stage.Dst := BlurredBuf;
    ExecuteStage(skBlur, Stage, Workers, MinV, MaxV);

    Stage.Src := BlurredBuf;
    Stage.Dst := EdgeBuf;
    ExecuteStage(skSobel, Stage, Workers, MinV, MaxV);
  finally
    Stage.Free;
  end;

  SetLength(OutPixels, OutCount);
  Span := MaxV - MinV;
  MinU8 := 255;
  MaxU8 := 0;
  SumU8 := 0;

  for I := 0 to OutCount - 1 do
  begin
    if Span < 1e-12 then
      Px := 0
    else
    begin
      Scaled := Trunc((EdgeBuf[I] - MinV) * 255.0 / Span + 0.5);
      if Scaled < 0 then Px := 0
      else if Scaled > 255 then Px := 255
      else Px := Byte(Scaled);
    end;
    OutPixels[I] := Px;
    if Px < MinU8 then MinU8 := Px;
    if Px > MaxU8 then MaxU8 := Px;
    Inc(SumU8, Px);
  end;

  HeaderStr := 'P5'#10 + IntToStr(OutW) + ' ' + IntToStr(OutH) + #10'255'#10;
  OutStream := TFileStream.Create(OutputPath, fmCreate);
  try
    OutStream.WriteBuffer(HeaderStr[1], Length(HeaderStr));
    if OutCount > 0 then
      OutStream.WriteBuffer(OutPixels[0], OutCount);
  finally
    OutStream.Free;
  end;

  MeanVal := SumU8 / OutCount;
  WriteLn('dimensions ', OutW, 'x', OutH, ' min ', MinU8, ' max ', MaxU8,
          ' mean ', Format('%.4f', [MeanVal]), ' sum ', SumU8);
end.
