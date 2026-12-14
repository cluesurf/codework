program BinaryTrees;

{$APPTYPE CONSOLE}
{$H+}

uses
  SysUtils;

type
  PTreeNode = ^TTreeNode;
  TTreeNode = record
    Left: PTreeNode;
    Right: PTreeNode;
  end;

function MakeTree(Depth: Integer): PTreeNode;
begin
  New(Result);
  if Depth = 0 then
  begin
    Result^.Left := nil;
    Result^.Right := nil;
  end
  else
  begin
    Result^.Left := MakeTree(Depth - 1);
    Result^.Right := MakeTree(Depth - 1);
  end;
end;

function CheckTree(Node: PTreeNode): Int64;
begin
  if Node^.Left = nil then
    Result := 1
  else
    Result := 1 + CheckTree(Node^.Left) + CheckTree(Node^.Right);
end;

procedure FreeTree(Node: PTreeNode);
begin
  if Node = nil then
    Exit;
  if Node^.Left <> nil then
    FreeTree(Node^.Left);
  if Node^.Right <> nil then
    FreeTree(Node^.Right);
  Dispose(Node);
end;

var
  MaxDepth, MinDepth, EffectiveMax, StretchDepth, Depth: Integer;
  Iterations, I, Total: Int64;
  StretchTree, LongLivedTree, TempTree: PTreeNode;
begin
  MaxDepth := 14;
  if ParamCount >= 1 then
    MaxDepth := StrToIntDef(ParamStr(1), 14);

  MinDepth := 4;
  if MaxDepth < MinDepth + 2 then
    EffectiveMax := MinDepth + 2
  else
    EffectiveMax := MaxDepth;
  StretchDepth := EffectiveMax + 1;

  StretchTree := MakeTree(StretchDepth);
  WriteLn('stretch tree of depth ', StretchDepth, #9' check: ', CheckTree(StretchTree));
  FreeTree(StretchTree);

  LongLivedTree := MakeTree(EffectiveMax);

  Depth := MinDepth;
  while Depth <= EffectiveMax do
  begin
    Iterations := Int64(1) shl (EffectiveMax - Depth + MinDepth);
    Total := 0;
    for I := 1 to Iterations do
    begin
      TempTree := MakeTree(Depth);
      Inc(Total, CheckTree(TempTree));
      FreeTree(TempTree);
    end;
    WriteLn(Iterations, #9' trees of depth ', Depth, #9' check: ', Total);
    Inc(Depth, 2);
  end;

  WriteLn('long lived tree of depth ', EffectiveMax, #9' check: ', CheckTree(LongLivedTree));
  FreeTree(LongLivedTree);
end.
