// Cross-compile from one host using Free Pascal CPU (-P) and OS (-T) flags:
// fpc -Px86_64 -Tlinux -O2 -ohello-linux built-in-cross-compilation.pas
// fpc -Paarch64 -Tdarwin -O2 -ohello-macos built-in-cross-compilation.pas
{$mode objfpc}{$H+}
program BuiltInCrossCompilation;

begin
  WriteLn('Hello, Ada!');
end.
