{$mode objfpc}{$H+}
program ConditionalCompilation;

function PlatformSeparator: string;
begin
{$IFDEF WINDOWS}
  Result := '\';
{$ELSE}
  Result := '/';
{$ENDIF}
end;

begin
  WriteLn(PlatformSeparator);
end.
