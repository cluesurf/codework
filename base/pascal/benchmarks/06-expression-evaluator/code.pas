{$mode objfpc}{$H+}
unit code;

interface

procedure RunExpressionEvaluator(const InputPath: AnsiString);

implementation

uses
  SysUtils, Classes, Math;

type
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

var
  FS: TFormatSettings;
  Nodes: array of TExprNode;
  Tokens: array of AnsiString;
  TokPos: SizeInt;
  Env: array of TEnvBinding;
  EnvLen: SizeInt;
  ErrKind: AnsiString;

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
  NodeIdx, ArgCount, ValIdx, BodyIdx, ChildIdx: Integer;
  ArgList: array of Integer;
  ParsedNum: Double;
begin
  if ErrKind <> '' then
    Exit(-1);
  if TokPos >= Length(Tokens) then
  begin
    ErrKind := 'syntax_error';
    Exit(-1);
  end;
  Tok := Tokens[TokPos];
  Inc(TokPos);
  if Tok = ')' then
  begin
    ErrKind := 'syntax_error';
    Exit(-1);
  end;

  if Tok <> '(' then
  begin
    if IsNumberToken(Tok) then
    begin
      if not TryStrToFloat(Tok, ParsedNum, FS) then
      begin
        ErrKind := 'syntax_error';
        Exit(-1);
      end;
      NodeIdx := AllocNode(ekNum);
      Nodes[NodeIdx].NumVal := ParsedNum;
      Exit(NodeIdx);
    end;
    if IsIdent(Tok) then
    begin
      NodeIdx := AllocNode(ekVar);
      Nodes[NodeIdx].StrVal := Tok;
      Exit(NodeIdx);
    end;
    ErrKind := 'syntax_error';
    Exit(-1);
  end;

  if (TokPos >= Length(Tokens)) or (Tokens[TokPos] = ')') then
  begin
    ErrKind := 'syntax_error';
    Exit(-1);
  end;
  Head := Tokens[TokPos];
  Inc(TokPos);

  if Head = 'let' then
  begin
    if TokPos >= Length(Tokens) then
    begin
      ErrKind := 'syntax_error';
      Exit(-1);
    end;
    Name := Tokens[TokPos];
    Inc(TokPos);
    if not IsIdent(Name) then
    begin
      ErrKind := 'syntax_error';
      Exit(-1);
    end;
    ValIdx := ParseExpr;
    if ErrKind <> '' then
      Exit(-1);
    BodyIdx := ParseExpr;
    if ErrKind <> '' then
      Exit(-1);
    if (TokPos >= Length(Tokens)) or (Tokens[TokPos] <> ')') then
    begin
      ErrKind := 'syntax_error';
      Exit(-1);
    end;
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
    begin
      ErrKind := 'syntax_error';
      Exit(-1);
    end;
    Name := Tokens[TokPos];
    Inc(TokPos);
    if not IsIdent(Name) then
    begin
      ErrKind := 'syntax_error';
      Exit(-1);
    end;
    ArgList := nil;
    ArgCount := 0;
    while (TokPos < Length(Tokens)) and (Tokens[TokPos] <> ')') do
    begin
      ChildIdx := ParseExpr;
      if ErrKind <> '' then
        Exit(-1);
      SetLength(ArgList, ArgCount + 1);
      ArgList[ArgCount] := ChildIdx;
      Inc(ArgCount);
    end;
    if (TokPos >= Length(Tokens)) or (Tokens[TokPos] <> ')') then
    begin
      ErrKind := 'syntax_error';
      Exit(-1);
    end;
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
      ChildIdx := ParseExpr;
      if ErrKind <> '' then
        Exit(-1);
      SetLength(ArgList, ArgCount + 1);
      ArgList[ArgCount] := ChildIdx;
      Inc(ArgCount);
    end;
    if (TokPos >= Length(Tokens)) or (Tokens[TokPos] <> ')') then
    begin
      ErrKind := 'syntax_error';
      Exit(-1);
    end;
    Inc(TokPos);
    if Head = 'neg' then
    begin
      if ArgCount <> 1 then
      begin
        ErrKind := 'arity_mismatch';
        Exit(-1);
      end;
      NodeIdx := AllocNode(ekNeg);
      Nodes[NodeIdx].LeftIdx := ArgList[0];
      Exit(NodeIdx);
    end;
    if ArgCount <> 2 then
    begin
      ErrKind := 'arity_mismatch';
      Exit(-1);
    end;
    NodeIdx := AllocNode(ekBin);
    Nodes[NodeIdx].OpChar := Head[1];
    Nodes[NodeIdx].LeftIdx := ArgList[0];
    Nodes[NodeIdx].RightIdx := ArgList[1];
    Exit(NodeIdx);
  end;

  ErrKind := 'syntax_error';
  Result := -1;
end;

function EnsureFinite(V: Double): Double;
begin
  if IsNan(V) or IsInfinite(V) then
  begin
    ErrKind := 'division_by_zero';
    Exit(0.0);
  end;
  Result := V;
end;

function SafePow(Base, Exponent: Double): Double;
var
  Sign, Mag: Double;
  ExpInt: Int64;
begin
  if Exponent = 0.0 then
    Exit(1.0);
  if Base = 0.0 then
  begin
    if Exponent > 0.0 then
      Exit(0.0);
    ErrKind := 'division_by_zero';
    Exit(0.0);
  end;
  if Base > 0.0 then
  begin
    if (Frac(Exponent) = 0.0) and (Abs(Exponent) <= 1000000.0) then
      Result := IntPower(Base, Integer(Trunc(Exponent)))
    else
      Result := Exp(Exponent * Ln(Base));
    Exit(EnsureFinite(Result));
  end;
  if Frac(Exponent) <> 0.0 then
  begin
    ErrKind := 'division_by_zero';
    Exit(0.0);
  end;
  Sign := 1.0;
  if Abs(Exponent) < 9007199254740992.0 then
  begin
    ExpInt := Trunc(Exponent);
    if Odd(ExpInt) then
      Sign := -1.0;
  end;
  if Abs(Exponent) <= 1000000.0 then
    Mag := IntPower(-Base, Integer(Trunc(Exponent)))
  else
    Mag := Exp(Exponent * Ln(-Base));
  Result := EnsureFinite(Sign * Mag);
end;

function EvalNode(Idx: Integer): Double;
var
  I, ExpectedArity, SavedEnvLen: SizeInt;
  L, R, OutVal, Val: Double;
  FnName: AnsiString;
  Vals: array of Double;
  Found: Boolean;
begin
  if ErrKind <> '' then
    Exit(0.0);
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
        begin
          ErrKind := 'unbound_variable';
          Exit(0.0);
        end;
        Result := Val;
      end;
    ekNeg:
      begin
        Val := EvalNode(Nodes[Idx].LeftIdx);
        if ErrKind <> '' then
          Exit(0.0);
        Result := -Val;
      end;
    ekBin:
      begin
        L := EvalNode(Nodes[Idx].LeftIdx);
        if ErrKind <> '' then
          Exit(0.0);
        R := EvalNode(Nodes[Idx].RightIdx);
        if ErrKind <> '' then
          Exit(0.0);
        case Nodes[Idx].OpChar of
          '+': OutVal := L + R;
          '-': OutVal := L - R;
          '*': OutVal := L * R;
          '/':
            begin
              if R = 0.0 then
              begin
                ErrKind := 'division_by_zero';
                Exit(0.0);
              end;
              OutVal := L / R;
            end;
        else
          OutVal := 0.0;
        end;
        Result := EnsureFinite(OutVal);
      end;
    ekLet:
      begin
        Val := EvalNode(Nodes[Idx].LeftIdx);
        if ErrKind <> '' then
          Exit(0.0);
        SavedEnvLen := EnvLen;
        if EnvLen >= Length(Env) then
          SetLength(Env, EnvLen + 16);
        Env[EnvLen].Name := Nodes[Idx].StrVal;
        Env[EnvLen].Value := Val;
        Inc(EnvLen);
        Result := EvalNode(Nodes[Idx].RightIdx);
        EnvLen := SavedEnvLen;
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
        begin
          ErrKind := 'unknown_function';
          Exit(0.0);
        end;

        if Length(Nodes[Idx].Args) <> ExpectedArity then
        begin
          ErrKind := 'arity_mismatch';
          Exit(0.0);
        end;

        SetLength(Vals, ExpectedArity);
        for I := 0 to ExpectedArity - 1 do
        begin
          Vals[I] := EvalNode(Nodes[Idx].Args[I]);
          if ErrKind <> '' then
            Exit(0.0);
        end;

        if FnName = 'abs' then
          OutVal := Abs(Vals[0])
        else if FnName = 'min' then
          OutVal := Min(Vals[0], Vals[1])
        else if FnName = 'max' then
          OutVal := Max(Vals[0], Vals[1])
        else if FnName = 'pow' then
          OutVal := SafePow(Vals[0], Vals[1])
        else
          OutVal := Min(Max(Vals[0], Vals[1]), Vals[2]);
        if ErrKind <> '' then
          Exit(0.0);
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
  SetExceptionMask([exInvalidOp, exDenormalized, exZeroDivide, exOverflow, exUnderflow, exPrecision]);
  FS := DefaultFormatSettings;
  FS.DecimalSeparator := '.';

  Lines := TStringList.Create;
  Lines.LoadFromFile(InputPath);
  for I := 0 to Lines.Count - 1 do
  begin
    Line := Trim(Lines[I]);
    if (Line = '') or (Line[1] = '#') then
      Continue;
    Nodes := nil;
    ErrKind := '';
    Val := 0.0;
    TokenizeSexp(Line);
    TokPos := 0;
    RootIdx := ParseExpr;
    if (ErrKind = '') and (TokPos <> Length(Tokens)) then
      ErrKind := 'syntax_error';
    if ErrKind = '' then
    begin
      EnvLen := 0;
      Val := EvalNode(RootIdx);
    end;
    if ErrKind = '' then
    begin
      if Abs(Val) < 1e-12 then
        Val := 0.0;
      WriteLn('ok ', Format('%.6f', [Val], FS));
    end
    else
      WriteLn('error ', ErrKind);
  end;
  Lines.Free;
end;

end.
