// Delphi links the RTL statically by default (omit -LU runtime packages):
// dcc64 Hello.dpr
// dcclinux64 Hello.dpr
program Hello;

{$APPTYPE CONSOLE}

begin
  WriteLn('Hello, Ada!');
end.
