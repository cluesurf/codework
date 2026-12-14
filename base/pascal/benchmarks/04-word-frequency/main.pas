{$mode objfpc}{$H+}
program WordFrequency;

uses
  SysUtils, Classes, Math;

type
  TWordEntry = record
    Word: AnsiString;
    Hash: UInt32;
    Count: Int64;
    Used: Boolean;
  end;

var
  Buckets: array of TWordEntry;
  BucketCap: SizeInt;
  UniqueCount: SizeInt;
  TotalWords: Int64;

function HashWord(const S: AnsiString): UInt32;
var
  I: SizeInt;
  H: UInt32;
begin
  H := 2166136261;
  for I := 1 to Length(S) do
  begin
    H := H xor Ord(S[I]);
    H := UInt32(UInt64(H) * 16777619);
  end;
  Result := H;
end;

procedure Rehash(NewCap: SizeInt);
var
  OldBuckets: array of TWordEntry;
  I, Mask, Idx: SizeInt;
begin
  OldBuckets := Buckets;
  Buckets := nil;
  SetLength(Buckets, NewCap);
  BucketCap := NewCap;
  Mask := NewCap - 1;
  for I := 0 to Length(OldBuckets) - 1 do
  begin
    if OldBuckets[I].Used then
    begin
      Idx := OldBuckets[I].Hash and Mask;
      while Buckets[Idx].Used do
        Idx := (Idx + 1) and Mask;
      Buckets[Idx] := OldBuckets[I];
    end;
  end;
end;

procedure AddWord(const W: AnsiString);
var
  H: UInt32;
  Mask, Idx: SizeInt;
begin
  if (UniqueCount + 1) * 10 >= BucketCap * 7 then
    Rehash(BucketCap * 2);
  H := HashWord(W);
  Mask := BucketCap - 1;
  Idx := H and Mask;
  while Buckets[Idx].Used do
  begin
    if (Buckets[Idx].Hash = H) and (Buckets[Idx].Word = W) then
    begin
      Inc(Buckets[Idx].Count);
      Inc(TotalWords);
      Exit;
    end;
    Idx := (Idx + 1) and Mask;
  end;
  Buckets[Idx].Used := True;
  Buckets[Idx].Hash := H;
  Buckets[Idx].Word := W;
  Buckets[Idx].Count := 1;
  Inc(UniqueCount);
  Inc(TotalWords);
end;

function EntryComesBefore(const A, B: TWordEntry): Boolean;
begin
  if A.Count <> B.Count then
    Result := A.Count > B.Count
  else
    Result := CompareStr(A.Word, B.Word) < 0;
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
    while EntryComesBefore(Arr[I], Pivot) do Inc(I);
    while EntryComesBefore(Pivot, Arr[J]) do Dec(J);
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
  InputPath, WordStr: AnsiString;
  TopN: SizeInt;
  Stream: TFileStream;
  Buf: array of Byte;
  FileLen, I, StartIdx, WLen, K, OutIdx, PrintLimit: SizeInt;
  B: Byte;
  IsLetter: Boolean;
  Entries: array of TWordEntry;
begin
  if ParamCount < 1 then
  begin
    WriteLn(StdErr, 'Usage: program <input_file> [top_n]');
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

  UniqueCount := 0;
  TotalWords := 0;
  Rehash(1024);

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
      WLen := I - StartIdx;
      SetLength(WordStr, WLen);
      for K := 0 to WLen - 1 do
      begin
        B := Buf[StartIdx + K];
        if B <= 90 then
          WordStr[K + 1] := Chr(B + 32)
        else
          WordStr[K + 1] := Chr(B);
      end;
      AddWord(WordStr);
      StartIdx := -1;
    end;
  end;

  if StartIdx >= 0 then
  begin
    WLen := FileLen - StartIdx;
    SetLength(WordStr, WLen);
    for K := 0 to WLen - 1 do
    begin
      B := Buf[StartIdx + K];
      if B <= 90 then
        WordStr[K + 1] := Chr(B + 32)
      else
        WordStr[K + 1] := Chr(B);
    end;
    AddWord(WordStr);
  end;

  SetLength(Entries, UniqueCount);
  OutIdx := 0;
  for I := 0 to BucketCap - 1 do
  begin
    if Buckets[I].Used then
    begin
      Entries[OutIdx] := Buckets[I];
      Inc(OutIdx);
    end;
  end;

  if UniqueCount > 1 then
    QuickSortEntries(Entries, 0, UniqueCount - 1);

  PrintLimit := Min(TopN, UniqueCount);
  for I := 0 to PrintLimit - 1 do
    WriteLn(Entries[I].Word, ' ', Entries[I].Count);

  WriteLn('total ', TotalWords, ' unique ', UniqueCount);
end.
