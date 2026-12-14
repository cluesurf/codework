program ConditionalCompilation;

function PlatformSep: Char;
begin
{$IFDEF MSDOS}
  PlatformSep := '\';
{$ELSE}
  PlatformSep := '/';
{$ENDIF}
end;

begin
  WriteLn(PlatformSep);
end.
