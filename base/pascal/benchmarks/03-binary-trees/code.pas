{$mode objfpc}{$H+}
unit code;

interface

procedure RunBinaryTrees(MaxDepth: Integer);

implementation

uses
  Math;

type
  PNode = ^TNode;
  TNode = record
    Left: PNode;
    Right: PNode;
  end;

function MakeTree(Depth: Integer): PNode;
begin
  New(Result);
  if Depth > 0 then
  begin
    Result^.Left := MakeTree(Depth - 1);
    Result^.Right := MakeTree(Depth - 1);
  end
  else
  begin
    Result^.Left := nil;
    Result^.Right := nil;
  end;
end;

function CheckTree(Node: PNode): Int64;
begin
  if Node^.Left = nil then
    Result := 1
  else
    Result := 1 + CheckTree(Node^.Left) + CheckTree(Node^.Right);
end;

procedure FreeTree(Node: PNode);
begin
  if Node <> nil then
  begin
    FreeTree(Node^.Left);
    FreeTree(Node^.Right);
    Dispose(Node);
  end;
end;

procedure RunBinaryTrees(MaxDepth: Integer);
var
  MinDepth, EffectiveMax, StretchDepth, Depth: Integer;
  Iterations, I, Total, StretchCheck, LongCheck: Int64;
  StretchTree, LongLivedTree, TempTree: PNode;
begin
  MinDepth := 4;
  EffectiveMax := Max(MinDepth + 2, MaxDepth);
  StretchDepth := EffectiveMax + 1;

  StretchTree := MakeTree(StretchDepth);
  StretchCheck := CheckTree(StretchTree);
  FreeTree(StretchTree);
  WriteLn('stretch tree of depth ', StretchDepth, #9' check: ', StretchCheck);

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

  LongCheck := CheckTree(LongLivedTree);
  FreeTree(LongLivedTree);
  WriteLn('long lived tree of depth ', EffectiveMax, #9' check: ', LongCheck);
end;

end.
