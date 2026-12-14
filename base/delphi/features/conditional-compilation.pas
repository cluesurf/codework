program ConditionalCompilation;

{$APPTYPE CONSOLE}

function PlatformSep: string;
begin
{$IFDEF MSWINDOWS}
  Result := '\';
{$ELSE}
  Result := '/';
{$ENDIF}
end;

begin
  WriteLn(PlatformSep);
end.
