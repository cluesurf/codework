// Free Pascal statically links its RTL with direct Linux syscalls (0 shared libs):
// fpc -O3 -Xs -ohello single-static-binary-distribution.pas
// ldd ./hello && ./hello
{$mode objfpc}{$H+}
program SingleStaticBinary;

begin
  WriteLn('Hello, Ada!');
end.
