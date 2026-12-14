// Cross-compile one Delphi source file from a single RAD Studio install:
// dcclinux64 Hello.dpr   (x86_64-linux ELF executable)
// dccosxarm64 Hello.dpr  (aarch64-macos Mach-O executable)
program Hello;

{$APPTYPE CONSOLE}

begin
  WriteLn('Hello, Ada!');
end.
