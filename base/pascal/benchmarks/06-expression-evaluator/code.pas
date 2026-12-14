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

  PExprNode = ^TExprNode;
  TExprNodeArray = array of PExprNode;
  TExprNode = record
    Kind: TExprKind;
    NumVal: Double;
    Name: AnsiString;
    Op: Char;
    Left: PExprNode;
    Right: PExprNode;
    Body: PExprNode;
    Args: TExprNodeArray;
  end;

  TEnvBinding = record
    Name: AnsiString;
    Value: Double;
  end;
  TEnvBindings = array of TEnvBinding;
  TTokenArray = array of AnsiString;

constructor EEvalError.CreateKind(const AKind: AnsiString);
begin
  inherited Create(AKind);
  Kind := AKind;
end;

procedure FreeExpr(Node: PExprNode);
var
  I: SizeInt;
begin
  if Node = nil then
    Exit;
  FreeExpr(Node^.Left);
  FreeExpr(Node^.Right);
  FreeExpr(Node^.Body);
  I := 0;
  while I < Length(Node^.Args) do
  begin
    FreeExpr(Node^.Args[I]);
    Inc(I);
  end;
  Dispose(Node);
end;

function IsSpace(C: Char): Boolean;
begin
  Result := Ord(C) <= 32;
end;

function TrimAscii(const S: AnsiString): AnsiString;
var
  L, StartIdx, EndIdx: SizeInt;
begin
  L := Length(S);
  StartIdx := 1;
  while (StartIdx <= L) and IsSpace(S[StartIdx]) do
    Inc(StartIdx);
  EndIdx := L;
  while (EndIdx >= StartIdx) and IsSpace(S[EndIdx]) do
    Dec(EndIdx);
  if StartIdx > EndIdx then
    Result := ''
  else
    Result := Copy(S, StartIdx, EndIdx - StartIdx + 1);
end;

function IsIdentToken(const Tok: AnsiString): Boolean;
var
  I, L: SizeInt;
  C: Char;
begin
  L := Length(Tok);
  if L = 0 then
    Exit(False);
  C := Tok[1];
  if not (((C >= 'A') and (C <= 'Z')) or ((C >= 'a') and (C <= 'z')) or (C = '_')) then
    Exit(False);
  I := 2;
  while I <= L do
  begin
    C := Tok[I];
    if not (((C >= 'A') and (C <= 'Z')) or ((C >= 'a') and (C <= 'z')) or
            ((C >= '0') and (C <= '9')) or (C = '_')) then
      Exit(False);
    Inc(I);
  end;
  Result := True;
end;

function IsNumberToken(const Tok: AnsiString): Boolean;
var
  I, L, IntDigits, FracDigits: SizeInt;
begin
  L := Length(Tok);
  if L = 0 then
    Exit(False);
  I := 1;
  if Tok[1] = '-' then
  begin
    Inc(I);
    if I > L then
      Exit(False);
  end;
  IntDigits := 0;
  while (I <= L) and (Tok[I] >= '0') and (Tok[I] <= '9') do
  begin
    Inc(IntDigits);
    Inc(I);
  end;
  if IntDigits = 0 then
    Exit(False);
  if I > L then
    Exit(True);
  if Tok[I] <> '.' then
    Exit(False);
  Inc(I);
  FracDigits := 0;
  while (I <= L) and (Tok[I] >= '0') and (Tok[I] <= '9') do
  begin
    Inc(FracDigits);
    Inc(I);
  end;
  Result := (FracDigits > 0) and (I > L);
end;

function TokenizeLine(const Line: AnsiString): TTokenArray;
var
  I, L, StartIdx, Count: SizeInt;
begin
  Result := nil;
  Count := 0;
  L := Length(Line);
  I := 1;
  while I <= L do
  begin
    if IsSpace(Line[I]) then
    begin
      Inc(I);
      Continue;
    end;
    if (Line[I] = '(') or (Line[I] = ')') then
    begin
      SetLength(Result, Count + 1);
      Result[Count] := Line[I];
      Inc(Count);
      Inc(I);
      Continue;
    end;
    StartIdx := I;
    while (I <= L) and (not IsSpace(Line[I])) and (Line[I] <> '(') and (Line[I] <> ')') do
      Inc(I);
    SetLength(Result, Count + 1);
    Result[Count] := Copy(Line, StartIdx, I - StartIdx);
    Inc(Count);
  end;
end;

function ParseExpr(const Tokens: TTokenArray; var Pos: SizeInt): PExprNode;
var
  Tok, Head, Name: AnsiString;
  ValNum: Double;
  ErrCode: Integer;
  Args: TExprNodeArray;
  ArgCount, I: SizeInt;
  ValNode, BodyNode: PExprNode;
begin
  if Pos >= Length(Tokens) then
    raise EEvalError.CreateKind('syntax_error');
  Tok := Tokens[Pos];
  Inc(Pos);

  if Tok = ')' then
    raise EEvalError.CreateKind('syntax_error');

  if Tok <> '(' then
  begin
    if IsNumberToken(Tok) then
    begin
      Val(Tok, ValNum, ErrCode);
      if ErrCode <> 0 then
        raise EEvalError.CreateKind('syntax_error');
      New(Result);
      FillChar(Result^, SizeOf(TExprNode), 0);
      Result^.Kind := ekNum;
      Result^.NumVal := ValNum;
      Exit;
    end;
    if IsIdentToken(Tok) then
    begin
      New(Result);
      FillChar(Result^, SizeOf(TExprNode), 0);
      Result^.Kind := ekVar;
      Result^.Name := Tok;
      Exit;
    end;
    raise EEvalError.CreateKind('syntax_error');
  end;

  if (Pos >= Length(Tokens)) or (Tokens[Pos] = ')') then
    raise EEvalError.CreateKind('syntax_error');
  Head := Tokens[Pos];
  Inc(Pos);

  if Head = 'let' then
  begin
    if Pos >= Length(Tokens) then
      raise EEvalError.CreateKind('syntax_error');
    Name := Tokens[Pos];
    Inc(Pos);
    if not IsIdentToken(Name) then
      raise EEvalError.CreateKind('syntax_error');
    ValNode := nil;
    BodyNode := nil;
    try
      ValNode := ParseExpr(Tokens, Pos);
      BodyNode := ParseExpr(Tokens, Pos);
      if (Pos >= Length(Tokens)) or (Tokens[Pos] <> ')') then
        raise EEvalError.CreateKind('syntax_error');
      Inc(Pos);
      New(Result);
      FillChar(Result^, SizeOf(TExprNode), 0);
      Result^.Kind := ekLet;
      Result^.Name := Name;
      Result^.Left := ValNode;
      Result^.Body := BodyNode;
      ValNode := nil;
      BodyNode := nil;
      Exit;
    except
      FreeExpr(ValNode);
      FreeExpr(BodyNode);
      raise;
    end;
  end;

  if Head = 'call' then
  begin
    if Pos >= Length(Tokens) then
      raise EEvalError.CreateKind('syntax_error');
    Name := Tokens[Pos];
    Inc(Pos);
    if not IsIdentToken(Name) then
      raise EEvalError.CreateKind('syntax_error');
    Args := nil;
    ArgCount := 0;
    try
      while (Pos < Length(Tokens)) and (Tokens[Pos] <> ')') do
      begin
        SetLength(Args, ArgCount + 1);
        Args[ArgCount] := nil;
        Args[ArgCount] := ParseExpr(Tokens, Pos);
        Inc(ArgCount);
      end;
      if (Pos >= Length(Tokens)) or (Tokens[Pos] <> ')') then
        raise EEvalError.CreateKind('syntax_error');
      Inc(Pos);
      New(Result);
      FillChar(Result^, SizeOf(TExprNode), 0);
      Result^.Kind := ekCall;
      Result^.Name := Name;
      Result^.Args := Args;
      Args := nil;
      Exit;
    except
      I := 0;
      while I < Length(Args) do
      begin
        FreeExpr(Args[I]);
        Inc(I);
      end;
      raise;
    end;
  end;

  if (Head = 'neg') or (Head = '+') or (Head = '-') or (Head = '*') or (Head = '/') then
  begin
    Args := nil;
    ArgCount := 0;
    try
      while (Pos < Length(Tokens)) and (Tokens[Pos] <> ')') do
      begin
        SetLength(Args, ArgCount + 1);
        Args[ArgCount] := nil;
        Args[ArgCount] := ParseExpr(Tokens, Pos);
        Inc(ArgCount);
      end;
      if (Pos >= Length(Tokens)) or (Tokens[Pos] <> ')') then
        raise EEvalError.CreateKind('syntax_error');
      Inc(Pos);
      if Head = 'neg' then
      begin
        if ArgCount <> 1 then
          raise EEvalError.CreateKind('arity_mismatch');
        New(Result);
        FillChar(Result^, SizeOf(TExprNode), 0);
        Result^.Kind := ekNeg;
        Result^.Left := Args[0];
        Args := nil;
        Exit;
      end;
      if ArgCount <> 2 then
        raise EEvalError.CreateKind('arity_mismatch');
      New(Result);
      FillChar(Result^, SizeOf(TExprNode), 0);
      Result^.Kind := ekBin;
      Result^.Op := Head[1];
      Result^.Left := Args[0];
      Result^.Right := Args[1];
      Args := nil;
      Exit;
    except
      I := 0;
      while I < Length(Args) do
      begin
        FreeExpr(Args[I]);
        Inc(I);
      end;
      raise;
    end;
  end;

  raise EEvalError.CreateKind('syntax_error');
end;

function EvalExpr(Node: PExprNode; const Env: TEnvBindings; EnvCount: SizeInt): Double;
var
  I, ExpectedArity: SizeInt;
  L, R, OutVal, BindVal: Double;
  Vals: array of Double;
  Found: Boolean;
  EnvCopy: TEnvBindings;
begin
  case Node^.Kind of
    ekNum:
      Exit(Node^.NumVal);
    ekVar:
      begin
        Found := False;
        OutVal := 0.0;
        I := EnvCount - 1;
        while I >= 0 do
        begin
          if Env[I].Name = Node^.Name then
          begin
            OutVal := Env[I].Value;
            Found := True;
            Break;
          end;
          Dec(I);
        end;
        if not Found then
          raise EEvalError.CreateKind('unbound_variable');
        Exit(OutVal);
      end;
    ekNeg:
      Exit(-EvalExpr(Node^.Left, Env, EnvCount));
    ekBin:
      begin
        L := EvalExpr(Node^.Left, Env, EnvCount);
        R := EvalExpr(Node^.Right, Env, EnvCount);
        case Node^.Op of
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
          raise EEvalError.CreateKind('syntax_error');
        end;
        if IsNan(OutVal) or IsInfinite(OutVal) then
          raise EEvalError.CreateKind('division_by_zero');
        Exit(OutVal);
      end;
    ekLet:
      begin
        BindVal := EvalExpr(Node^.Left, Env, EnvCount);
        SetLength(EnvCopy, EnvCount + 1);
        I := 0;
        while I < EnvCount do
        begin
          EnvCopy[I] := Env[I];
          Inc(I);
        end;
        EnvCopy[EnvCount].Name := Node^.Name;
        EnvCopy[EnvCount].Value := BindVal;
        Exit(EvalExpr(Node^.Body, EnvCopy, EnvCount + 1));
      end;
    ekCall:
      begin
        if Node^.Name = 'abs' then
          ExpectedArity := 1
        else if (Node^.Name = 'min') or (Node^.Name = 'max') or (Node^.Name = 'pow') then
          ExpectedArity := 2
        else if Node^.Name = 'clamp' then
          ExpectedArity := 3
        else
          raise EEvalError.CreateKind('unknown_function');

        if Length(Node^.Args) <> ExpectedArity then
          raise EEvalError.CreateKind('arity_mismatch');

        SetLength(Vals, ExpectedArity);
        I := 0;
        while I < ExpectedArity do
        begin
          Vals[I] := EvalExpr(Node^.Args[I], Env, EnvCount);
          Inc(I);
        end;

        if Node^.Name = 'abs' then
          OutVal := Abs(Vals[0])
        else if Node^.Name = 'min' then
          OutVal := Min(Vals[0], Vals[1])
        else if Node^.Name = 'max' then
          OutVal := Max(Vals[0], Vals[1])
        else if Node^.Name = 'pow' then
        begin
          if (Vals[0] < 0.0) and (Frac(Vals[1]) <> 0.0) then
            raise EEvalError.CreateKind('division_by_zero');
          if (Vals[0] = 0.0) and (Vals[1] < 0.0) then
            raise EEvalError.CreateKind('division_by_zero');
          OutVal := Power(Vals[0], Vals[1]);
        end
        else
          OutVal := Min(Max(Vals[0], Vals[1]), Vals[2]);

        if IsNan(OutVal) or IsInfinite(OutVal) then
          raise EEvalError.CreateKind('division_by_zero');
        Exit(OutVal);
      end;
  end;
  raise EEvalError.CreateKind('syntax_error');
end;

procedure RunExpressionEvaluator(const InputPath: AnsiString);
var
  FS: TFormatSettings;
  Trimmed, Formatted: AnsiString;
  Lines: TStringList;
  I, Pos: SizeInt;
  Tokens: TTokenArray;
  Root: PExprNode;
  EmptyEnv: TEnvBindings;
  ValResult: Double;
begin
  SetExceptionMask([exInvalidOp, exDenormalized, exZeroDivide, exOverflow, exUnderflow, exPrecision]);
  FS := DefaultFormatSettings;
  FS.DecimalSeparator := '.';

  Lines := TStringList.Create;
  try
    Lines.LoadFromFile(InputPath);
    I := 0;
    while I < Lines.Count do
    begin
      Trimmed := TrimAscii(Lines[I]);
      if (Trimmed <> '') and (Trimmed[1] <> '#') then
      begin
        Root := nil;
        try
          Tokens := TokenizeLine(Trimmed);
          Pos := 0;
          Root := ParseExpr(Tokens, Pos);
          if Pos <> Length(Tokens) then
            raise EEvalError.CreateKind('syntax_error');
          EmptyEnv := nil;
          ValResult := EvalExpr(Root, EmptyEnv, 0);
          if Abs(ValResult) < 1e-12 then
            ValResult := 0.0;
          Formatted := Format('%.6f', [ValResult], FS);
          if Formatted = '-0.000000' then
            Formatted := '0.000000';
          WriteLn('ok ', Formatted);
        except
          on E: EEvalError do
            WriteLn('error ', E.Kind);
          on E: Exception do
            WriteLn('error syntax_error');
        end;
        FreeExpr(Root);
      end;
      Inc(I);
    end;
  finally
    Lines.Free;
  end;
end;

end.
