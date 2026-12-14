program Monomorphization;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TMath = record
    class function AddPair<T>(const Left, Right: T; const Add: TFunc<T, T, T>): T; static;
    class function ByteSize<T>: Integer; static;
  end;

class function TMath.AddPair<T>(const Left, Right: T; const Add: TFunc<T, T, T>): T;
begin
  Result := Add(Left, Right);
end;

class function TMath.ByteSize<T>: Integer;
begin
  Result := SizeOf(T);
end;

var
  IntSum: Int32;
  FloatSum: Double;
begin
  IntSum := TMath.AddPair<Int32>(4, 7, function(A, B: Int32): Int32 begin Result := A + B; end);
  FloatSum := TMath.AddPair<Double>(1.5, 3.0, function(A, B: Double): Double begin Result := A + B; end);
  WriteLn(IntSum, ' (size ', TMath.ByteSize<Int32>, ')');
  WriteLn(FloatSum:0:1, ' (size ', TMath.ByteSize<Double>, ')');
end.
