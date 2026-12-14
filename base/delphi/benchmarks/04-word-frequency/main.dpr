program WordFrequency;

{$APPTYPE CONSOLE}
{$H+}

uses
  SysUtils, Classes, Math;

type
  TWordEntry = record
    Word: string;
    Count: Int64;
    Hash: QWord;
    Used: Boolean;
  end;

var
  Table: array of TWordEntry;
  TableCap: SizeInt;
  UniqueCount: SizeInt;
  TotalWords: Int64;

function HashBytes(const S: string): QWord;
var
  I: SizeInt;
begin
  Result := QWord($CBF29CE484222325);
  for I := 1 to Length(S) do
  begin
    Result := Result xor Ord(S[I]);
    Result := Result * QWord($100000001B3);
  end;
end;

procedure Rehash(NewCap: SizeInt);
var
  OldTable: array of TWordEntry;
  Mask, Idx, I: SizeInt;
begin
  OldTable := Table;
  TableCap := NewCap;
  SetLength(Table, TableCap);
  for I := 0 to TableCap - 1 do
    Table[I].Used := False;

  Mask := TableCap - 1;
  for I := 0 to Length(OldTable) - 1 do
  begin
    if OldTable[I].Used then
    begin
      Idx := SizeInt(OldTable[I].Hash and QWord(Mask));
      while Table[Idx].Used do
        Idx := (Idx + 1) and Mask;
      Table[Idx] := OldTable[I];
    end;
  end;
end;

procedure AddWord(const W: string);
var
  H: QWord;
  Mask, Idx: SizeInt;
begin
  if (UniqueCount + 1) * 10 >= TableCap * 7 then
    Rehash(TableCap * 2);

  H := HashBytes(W);
  Mask := TableCap - 1;
  Idx := SizeInt(H and QWord(Mask));
  while Table[Idx].Used do
  begin
    if (Table[Idx].Hash = H) and (Table[Idx].Word = W) then
    begin
      Inc(Table[Idx].Count);
      Inc(TotalWords);
      Exit;
    end;
    Idx := (Idx + 1) and Mask;
  end;

  Table[Idx].Word := W;
  Table[Idx].Count := 1;
  Table[Idx].Hash := H;
  Table[Idx].Used := True;
  Inc(UniqueCount);
  Inc(TotalWords);
end;

function CompareEntries(const A, B: TWordEntry): Integer;
begin
  if A.Count > B.Count then
    Result := -1
  else if A.Count < B.Count then
    Result := 1
  else if A.Word < B.Word then
    Result := -1
  else if A.Word > B.Word then
    Result := 1
  else
    Result := 0;
end;

procedure QuickSortEntries(var Arr: array of TWordEntry; Lo, Hi: SizeInt);
var
  I, J: SizeInt;
  Pivot, Tmp: TWordEntry;
begin
  I := Lo;
  J := Hi;
  Pivot := Arr[(Lo + Hi) div 2];
  repeat
    while CompareEntries(Arr[I], Pivot) < 0 do Inc(I);
    while CompareEntries(Arr[J], Pivot) > 0 do Dec(J);
    if I <= J then
    begin
      Tmp := Arr[I];
      Arr[I] := Arr[J];
      Arr[J] := Tmp;
      Inc(I);
      Dec(J);
    end;
  until I > J;
  if Lo < J then QuickSortEntries(Arr, Lo, J);
  if I < Hi then QuickSortEntries(Arr, I, Hi);
end;

var
  InputPath: string;
  TopN: SizeInt;
  Stream: TFileStream;
  Buf: TBytes;
  FileLen, I, StartIdx, WordLen, J, OutCount: SizeInt;
  B: Byte;
  IsLetter: Boolean;
  WordStr: string;
  Entries: array of TWordEntry;
begin
  if ParamCount < 1 then
  begin
    WriteLn(ErrOutput, 'Usage: main <input_file> [top_n]');
    Halt(1);
  end;

  InputPath := ParamStr(1);
  TopN := 10;
  if ParamCount >= 2 then
    TopN := Max(0, StrToIntDef(ParamStr(2), 10));

  Stream := TFileStream.Create(InputPath, fmOpenRead or fmShareDenyWrite);
  try
    FileLen := Stream.Size;
    SetLength(Buf, FileLen);
    if FileLen > 0 then
      Stream.ReadBuffer(Buf[0], FileLen);
  finally
    Stream.Free;
  end;

  TableCap := 1024;
  SetLength(Table, TableCap);
  UniqueCount := 0;
  TotalWords := 0;

  StartIdx := -1;
  for I := 0 to FileLen - 1 do
  begin
    B := Buf[I];
    IsLetter := ((B >= 65) and (B <= 90)) or ((B >= 97) and (B <= 122));
    if IsLetter then
    begin
      if StartIdx < 0 then
        StartIdx := I;
    end
    else if StartIdx >= 0 then
    begin
      WordLen := I - StartIdx;
      SetLength(WordStr, WordLen);
      for J := 0 to WordLen - 1 do
      begin
        B := Buf[StartIdx + J];
        if (B >= 65) and (B <= 90) then
          Inc(B, 32);
        WordStr[J + 1] := Chr(B);
      end;
      AddWord(WordStr);
      StartIdx := -1;
    end;
  end;

  if StartIdx >= 0 then
  begin
    WordLen := FileLen - StartIdx;
    SetLength(WordStr, WordLen);
    for J := 0 to WordLen - 1 do
    begin
      B := Buf[StartIdx + J];
      if (B >= 65) and (B <= 90) then
        Inc(B, 32);
      WordStr[J + 1] := Chr(B);
    end;
    AddWord(WordStr);
  end;

  if UniqueCount > 0 then
  begin
    SetLength(Entries, UniqueCount);
    J := 0;
    for I := 0 to TableCap - 1 do
    begin
      if Table[I].Used then
      begin
        Entries[J] := Table[I];
        Inc(J);
      end;
    end;
    QuickSortEntries(Entries, 0, UniqueCount - 1);
    OutCount := Min(TopN, UniqueCount);
    for I := 0 to OutCount - 1 do
      WriteLn(Entries[I].Word, ' ', Entries[I].Count);
  end;

  WriteLn('total ', TotalWords, ' unique ', UniqueCount);
end.
