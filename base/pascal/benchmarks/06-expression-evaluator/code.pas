{$mode objfpc}{$H+}
unit code;

interface

procedure RunExpressionEvaluator(const InputPath: AnsiString);

implementation

uses
  SysUtils, Classes, Math;

type
  EEvalError = class(Exception)
  public
    Kind: AnsiString;
    constructor CreateKind(const AKind: AnsiString);
  end;

  TExprKind = (ekNum, ekVar, ekNeg, ekBin, ekLet, ekCall);

  TExprNode = record
    Kind: TExprKind;
    NumVal: Double;
    StrVal: AnsiString;
    OpChar: Char;
    LeftIdx: Integer;
    RightIdx: Integer;
    Args: array of Integer;
  end;

  TEnvBinding = record
    Name: AnsiString;
    Value: Double;
  end;

constructor EEvalError.CreateKind(const AKind: AnsiString);
begin
  inherited Create(AKind);
  Kind := AKind;
end;

var
  FS: TFormatSettings;
  Nodes: array of TExprNode;
  Tokens: array of AnsiString;
  TokPos: SizeInt;
  Env: array of TEnvBinding;
  EnvLen: SizeInt;

function IsIdent(const S: AnsiString): Boolean;
var
  I: SizeInt;
  C: Char;
begin
  if Length(S) = 0 then
    Exit(False);
  C := S[1];
  if not (((C >= 'A') and (C <= 'Z')) or ((C >= 'a') and (C <= 'z')) or (C = '_')) then
    Exit(False);
  for I := 2 to Length(S) do
  begin
    C := S[I];
    if not (((C >= 'A') and (C <= 'Z')) or ((C >= 'a') and (C <= 'z')) or
            ((C >= '0') and (C <= '9')) or (C = '_')) then
      Exit(False);
  end;
  Result := True;
end;

function IsNumberToken(const S: AnsiString): Boolean;
var
  I, Len: SizeInt;
  SeenDot, HasIntDigit, HasFracDigit: Boolean;
begin
  Len := Length(S);
  if Len = 0 then
    Exit(False);
  I := 1;
  if S[1] = '-' then
  begin
    if Len = 1 then
      Exit(False);
    I := 2;
  end;
  SeenDot := False;
  HasIntDigit := False;
  HasFracDigit := False;
  while I <= Len do
  begin
    if (S[I] >= '0') and (S[I] <= '9') then
    begin
      if SeenDot then
        HasFracDigit := True
      else
        HasIntDigit := True;
    end
    else if (S[I] = '.') and (not SeenDot) then
    begin
      if not HasIntDigit then
        Exit(False);
      SeenDot := True;
    end
    else
      Exit(False);
    Inc(I);
  end;
  if SeenDot then
    Result := HasIntDigit and HasFracDigit
  else
    Result := HasIntDigit;
end;

procedure TokenizeSexp(const Line: AnsiString);
var
  I, J, Len, Count: SizeInt;
  C: Char;
begin
  Tokens := nil;
  Count := 0;
  Len := Length(Line);
  I := 1;
  while I <= Len do
  begin
    C := Line[I];
    if C <= ' ' then
    begin
      Inc(I);
      Continue;
    end;
    if (C = '(') or (C = ')') then
    begin
      SetLength(Tokens, Count + 1);
      Tokens[Count] := C;
      Inc(Count);
      Inc(I);
      Continue;
    end;
    J := I;
    while (J <= Len) and (Line[J] > ' ') and (Line[J] <> '(') and (Line[J] <> ')') do
      Inc(J);
    SetLength(Tokens, Count + 1);
    Tokens[Count] := Copy(Line, I, J - I);
    Inc(Count);
    I := J;
  end;
end;

function AllocNode(AKind: TExprKind): Integer;
var
  Idx: Integer;
begin
  Idx := Length(Nodes);
  SetLength(Nodes, Idx + 1);
  Nodes[Idx].Kind := AKind;
  Nodes[Idx].NumVal := 0.0;
  Nodes[Idx].StrVal := '';
  Nodes[Idx].OpChar := #0;
  Nodes[Idx].LeftIdx := -1;
  Nodes[Idx].RightIdx := -1;
  Nodes[Idx].Args := nil;
  Result := Idx;
end;

function ParseExpr: Integer;
var
  Tok, Head, Name: AnsiString;
  NodeIdx, ArgCount, ValIdx, BodyIdx: Integer;
  ArgList: array of Integer;
begin
  if TokPos >= Length(Tokens) then
    raise EEvalError.CreateKind('syntax_error');
  Tok := Tokens[TokPos];
  Inc(TokPos);
  if Tok = ')' then
    raise EEvalError.CreateKind('syntax_error');

  if Tok <> '(' then
  begin
    if IsNumberToken(Tok) then
    begin
      NodeIdx := AllocNode(ekNum);
      Nodes[NodeIdx].NumVal := StrToFloat(Tok, FS);
      Exit(NodeIdx);
    end;
    if IsIdent(Tok) then
    begin
      NodeIdx := AllocNode(ekVar);
      Nodes[NodeIdx].StrVal := Tok;
      Exit(NodeIdx);
    end;
    raise EEvalError.CreateKind('syntax_error');
  end;

  if (TokPos >= Length(Tokens)) or (Tokens[TokPos] = ')') then
    raise EEvalError.CreateKind('syntax_error');
  Head := Tokens[TokPos];
  Inc(TokPos);

  if Head = 'let' then
  begin
    if TokPos >= Length(Tokens) then
      raise EEvalError.CreateKind('syntax_error');
    Name := Tokens[TokPos];
    Inc(TokPos);
    if not IsIdent(Name) then
      raise EEvalError.CreateKind('syntax_error');
    ValIdx := ParseExpr;
    BodyIdx := ParseExpr;
    if (TokPos >= Length(Tokens)) or (Tokens[TokPos] <> ')') then
      raise EEvalError.CreateKind('syntax_error');
    Inc(TokPos);
    NodeIdx := AllocNode(ekLet);
    Nodes[NodeIdx].StrVal := Name;
    Nodes[NodeIdx].LeftIdx := ValIdx;
    Nodes[NodeIdx].RightIdx := BodyIdx;
    Exit(NodeIdx);
  end;

  if Head = 'call' then
  begin
    if TokPos >= Length(Tokens) then
      raise EEvalError.CreateKind('syntax_error');
    Name := Tokens[TokPos];
    Inc(TokPos);
    if not IsIdent(Name) then
      raise EEvalError.CreateKind('syntax_error');
    ArgList := nil;
    ArgCount := 0;
    while (TokPos < Length(Tokens)) and (Tokens[TokPos] <> ')') do
    begin
      SetLength(ArgList, ArgCount + 1);
      ArgList[ArgCount] := ParseExpr;
      Inc(ArgCount);
    end;
    if (TokPos >= Length(Tokens)) or (Tokens[TokPos] <> ')') then
      raise EEvalError.CreateKind('syntax_error');
    Inc(TokPos);
    NodeIdx := AllocNode(ekCall);
    Nodes[NodeIdx].StrVal := Name;
    Nodes[NodeIdx].Args := ArgList;
    Exit(NodeIdx);
  end;

  if (Head = 'neg') or (Head = '+') or (Head = '-') or (Head = '*') or (Head = '/') then
  begin
    ArgList := nil;
    ArgCount := 0;
    while (TokPos < Length(Tokens)) and (Tokens[TokPos] <> ')') do
    begin
      SetLength(ArgList, ArgCount + 1);
      ArgList[ArgCount] := ParseExpr;
      Inc(ArgCount);
    end;
    if (TokPos >= Length(Tokens)) or (Tokens[TokPos] <> ')') then
      raise EEvalError.CreateKind('syntax_error');
    Inc(TokPos);
    if Head = 'neg' then
    begin
      if ArgCount <> 1 then
        raise EEvalError.CreateKind('arity_mismatch');
      NodeIdx := AllocNode(ekNeg);
      Nodes[NodeIdx].LeftIdx := ArgList[0];
      Exit(NodeIdx);
    end;
    if ArgCount <> 2 then
      raise EEvalError.CreateKind('arity_mismatch');
    NodeIdx := AllocNode(ekBin);
    Nodes[NodeIdx].OpChar := Head[1];
    Nodes[NodeIdx].LeftIdx := ArgList[0];
    Nodes[NodeIdx].RightIdx := ArgList[1];
    Exit(NodeIdx);
  end;

  raise EEvalError.CreateKind('syntax_error');
end;

function EnsureFinite(V: Double): Double;
begin
  if IsNan(V) or IsInfinite(V) then
    raise EEvalError.CreateKind('division_by_zero');
  Result := V;
end;

function EvalNode(Idx: Integer): Double;
var
  I, ExpectedArity, SavedEnvLen: SizeInt;
  L, R, OutVal, Val: Double;
  FnName: AnsiString;
  Vals: array of Double;
  Found: Boolean;
begin
  case Nodes[Idx].Kind of
    ekNum:
      Result := Nodes[Idx].NumVal;
    ekVar:
      begin
        Found := False;
        Val := 0.0;
        for I := EnvLen - 1 downto 0 do
        begin
          if Env[I].Name = Nodes[Idx].StrVal then
          begin
            Val := Env[I].Value;
            Found := True;
            Break;
          end;
        end;
        if not Found then
          raise EEvalError.CreateKind('unbound_variable');
        Result := Val;
      end;
    ekNeg:
      Result := -EvalNode(Nodes[Idx].LeftIdx);
    ekBin:
      begin
        L := EvalNode(Nodes[Idx].LeftIdx);
        R := EvalNode(Nodes[Idx].RightIdx);
        try
          case Nodes[Idx].OpChar of
            '+': OutVal := L + R;
            '-': OutVal := L - R;
            '*': OutVal := L * R;
            '/':
              begin
                if R = 0.0 then
                  raise EEvalError.CreateKind('division_by_zero');
                OutVal := L / R;
              end;
          else
            OutVal := 0.0;
          end;
        except
          on E: EMathError do
            raise EEvalError.CreateKind('division_by_zero');
        end;
        Result := EnsureFinite(OutVal);
      end;
    ekLet:
      begin
        Val := EvalNode(Nodes[Idx].LeftIdx);
        SavedEnvLen := EnvLen;
        if EnvLen >= Length(Env) then
          SetLength(Env, EnvLen + 16);
        Env[EnvLen].Name := Nodes[Idx].StrVal;
        Env[EnvLen].Value := Val;
        Inc(EnvLen);
        try
          Result := EvalNode(Nodes[Idx].RightIdx);
        finally
          EnvLen := SavedEnvLen;
        end;
      end;
    ekCall:
      begin
        FnName := Nodes[Idx].StrVal;
        if FnName = 'abs' then
          ExpectedArity := 1
        else if (FnName = 'min') or (FnName = 'max') or (FnName = 'pow') then
          ExpectedArity := 2
        else if FnName = 'clamp' then
          ExpectedArity := 3
        else
          raise EEvalError.CreateKind('unknown_function');

        if Length(Nodes[Idx].Args) <> ExpectedArity then
          raise EEvalError.CreateKind('arity_mismatch');

        SetLength(Vals, ExpectedArity);
        for I := 0 to ExpectedArity - 1 do
          Vals[I] := EvalNode(Nodes[Idx].Args[I]);

        try
          if FnName = 'abs' then
            OutVal := Abs(Vals[0])
          else if FnName = 'min' then
            OutVal := Min(Vals[0], Vals[1])
          else if FnName = 'max' then
            OutVal := Max(Vals[0], Vals[1])
          else if FnName = 'pow' then
            OutVal := Power(Vals[0], Vals[1])
          else
            OutVal := Min(Max(Vals[0], Vals[1]), Vals[2]);
        except
          on E: EMathError do
            raise EEvalError.CreateKind('division_by_zero');
        end;
        Result := EnsureFinite(OutVal);
      end;
  else
    Result := 0.0;
  end;
end;

procedure RunExpressionEvaluator(const InputPath: AnsiString);
var
  Lines: TStringList;
  I: SizeInt;
  Line: AnsiString;
  RootIdx: Integer;
  Val: Double;
begin
  FS := DefaultFormatSettings;
  FS.DecimalSeparator := '.';

  Lines := TStringList.Create;
  try
    Lines.LoadFromFile(InputPath);
    for I := 0 to Lines.Count - 1 do
    begin
      Line := Trim(Lines[I]);
      if (Line = '') or (Line[1] = '#') then
        Continue;
      try
        Nodes := nil;
        TokenizeSexp(Line);
        TokPos := 0;
        RootIdx := ParseExpr;
        if TokPos <> Length(Tokens) then
          raise EEvalError.CreateKind('syntax_error');
        EnvLen := 0;
        Val := EvalNode(RootIdx);
        if Abs(Val) < 1e-12 then
          Val := 0.0;
        WriteLn('ok ', Format('%.6f', [Val], FS));
      except
        on E: EEvalError do
          WriteLn('error ', E.Kind);
        on E: Exception do
          WriteLn('error syntax_error');
      end;
    end;
  finally
    Lines.Free;
  end;
end;

end.
