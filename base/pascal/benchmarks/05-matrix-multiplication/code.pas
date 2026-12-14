{$mode objfpc}{$H+}
unit code;

interface

function RunMatrixMultiplication(const InputPath: AnsiString): Boolean;

implementation

uses
  SysUtils, Classes;

function NextToken(const S: AnsiString; var Pos: SizeInt): AnsiString;
var
  Len, Start: SizeInt;
begin
  Len := Length(S);
  while (Pos <= Len) and (S[Pos] <= ' ') do
    Inc(Pos);
  Start := Pos;
  while (Pos <= Len) and (S[Pos] > ' ') do
    Inc(Pos);
  if Pos > Start then
    Result := Copy(S, Start, Pos - Start)
  else
    Result := '';
end;

function FormatFixed6(V: Double; const FS: TFormatSettings): AnsiString;
begin
  if Abs(V) < 1e-12 then
    V := 0.0;
  Result := Format('%.6f', [V], FS);
end;

function RunMatrixMultiplication(const InputPath: AnsiString): Boolean;
var
  Content, Tok: AnsiString;
  Stream: TFileStream;
  FileLen: SizeInt;
  Pos: SizeInt;
  N, Count, I, K, J, IRow, KRow, Mid: SizeInt;
  A, B, C: array of Double;
  Aik, TraceSum, TotalSum: Double;
  FS: TFormatSettings;
begin
  FS := DefaultFormatSettings;
  FS.DecimalSeparator := '.';

  Stream := TFileStream.Create(InputPath, fmOpenRead or fmShareDenyWrite);
  try
    FileLen := Stream.Size;
    SetLength(Content, FileLen);
    if FileLen > 0 then
      Stream.ReadBuffer(Content[1], FileLen);
  finally
    Stream.Free;
  end;

  Pos := 1;
  Tok := NextToken(Content, Pos);
  if Tok = '' then
    Exit(False);
  N := StrToInt(Tok);
  Count := N * N;

  SetLength(A, Count);
  SetLength(B, Count);
  SetLength(C, Count);

  for I := 0 to Count - 1 do
    A[I] := StrToFloat(NextToken(Content, Pos), FS);
  for I := 0 to Count - 1 do
    B[I] := StrToFloat(NextToken(Content, Pos), FS);
  for I := 0 to Count - 1 do
    C[I] := 0.0;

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

  TraceSum := 0.0;
  for I := 0 to N - 1 do
    TraceSum := TraceSum + C[I * N + I];

  TotalSum := 0.0;
  for I := 0 to Count - 1 do
    TotalSum := TotalSum + C[I];

  Mid := N div 2;
  WriteLn('size ', N);
  WriteLn('trace ', FormatFixed6(TraceSum, FS));
  WriteLn('sum ', FormatFixed6(TotalSum, FS));
  WriteLn('corners ',
    FormatFixed6(C[0], FS), ' ',
    FormatFixed6(C[Mid * N + Mid], FS), ' ',
    FormatFixed6(C[Count - 1], FS));
  Result := True;
end;

end.
