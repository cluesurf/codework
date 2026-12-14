program CheckedArithmetic;

{$APPTYPE CONSOLE}
{$OVERFLOWCHECKS ON}
{$RANGECHECKS ON}

uses
  System.SysUtils;

function CheckedAdd(Left, Right: Byte): Byte;
begin
  Result := Left + Right;
end;

begin
  WriteLn(CheckedAdd(200, 50));
  try
    WriteLn(CheckedAdd(250, 10));
  except
    on E: ERangeError do
      WriteLn('overflow: ', E.Message);
    on E: EIntOverflow do
      WriteLn('overflow: ', E.Message);
  end;
end.
