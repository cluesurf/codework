// Compile directly into a standalone native executable:
// fpc -O3 -ohello native-compilation.pas && ./hello
{$mode objfpc}{$H+}
program Hello;

begin
  WriteLn('Hello, Ada!');
end.
