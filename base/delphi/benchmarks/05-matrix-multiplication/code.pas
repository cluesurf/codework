unit code;

{$H+}

interface

procedure RunMatrixMultiplication(const InputPath: string);

implementation

uses
  SysUtils, Classes;

function NextToken(const Data: AnsiString; var Pos: SizeInt): string;
var
  Len, Start: SizeInt;
begin
  Len := Length(Data);
  while (Pos <= Len) and (Ord(Data[Pos]) <= 32) do
    Inc(Pos);
  if Pos > Len then
    Exit('');
  Start := Pos;
  while (Pos <= Len) and (Ord(Data[Pos]) > 32) do
    Inc(Pos);
  Result := Copy(Data, Start, Pos - Start);
end;

function ParseDouble(const Tok: string): Double;
var
  ErrCode: Integer;
begin
  Val(Tok, Result, ErrCode);
  if ErrCode <> 0 then
  begin
    WriteLn(ErrOutput, 'Invalid float token: ', Tok);
    Halt(1);
  end;
end;

procedure RunMatrixMultiplication(const InputPath: string);
var
  Tok: string;
  Stream: TFileStream;
  Data: AnsiString;
  FileLen, Pos: SizeInt;
  N, Count, I, K, J, IRow, KRow, Mid: SizeInt;
  A, B, C: array of Double;
  Aik, Trace, Sum: Double;
begin
  DefaultFormatSettings.DecimalSeparator := '.';

  Stream := TFileStream.Create(InputPath, fmOpenRead or fmShareDenyWrite);
  try
    FileLen := Stream.Size;
    SetLength(Data, FileLen);
    if FileLen > 0 then
      Stream.ReadBuffer(Data[1], FileLen);
  finally
    Stream.Free;
  end;

  Pos := 1;
  Tok := NextToken(Data, Pos);
  if Tok = '' then
  begin
    WriteLn(ErrOutput, 'Empty matrix input');
    Halt(1);
  end;

  N := StrToInt(Tok);
  Count := N * N;
  SetLength(A, Count);
  SetLength(B, Count);
  SetLength(C, Count);
  for I := 0 to Count - 1 do
    C[I] := 0.0;

  for I := 0 to Count - 1 do
    A[I] := ParseDouble(NextToken(Data, Pos));
  for I := 0 to Count - 1 do
    B[I] := ParseDouble(NextToken(Data, Pos));

  for I := 0 to N - 1 do
  begin
    IRow := I * N;
    for K := 0 to N - 1 do
    begin
      Aik := A[IRow + K];
      KRow := K * N;
      for J := 0 to N - 1 do
        C[IRow + J] := C[IRow + J] + Aik * B[KRow + J];
    end;
  end;

  Trace := 0.0;
  for I := 0 to N - 1 do
    Trace := Trace + C[I * N + I];

  Sum := 0.0;
  for I := 0 to Count - 1 do
    Sum := Sum + C[I];

  Mid := N div 2;
  WriteLn('size ', N);
  WriteLn(Format('trace %.6f', [Trace]));
  WriteLn(Format('sum %.6f', [Sum]));
  WriteLn(Format('corners %.6f %.6f %.6f', [C[0], C[Mid * N + Mid], C[Count - 1]]));
end;

end.
