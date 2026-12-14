program ForeignFunctionDeclarations;

{$APPTYPE CONSOLE}

const
  LibC =
{$IFDEF MSWINDOWS}
    'msvcrt.dll'
{$ELSE}
  {$IFDEF MACOS}
    '/usr/lib/libSystem.dylib'
  {$ELSE}
    'libc.so.6'
  {$ENDIF}
{$ENDIF};

function CAbs(Value: Int32): Int32; cdecl; external LibC name 'abs';

begin
  WriteLn(CAbs(-42));
  WriteLn(CAbs(17));
end.
