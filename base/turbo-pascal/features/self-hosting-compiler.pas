{ Stage-1 TPC compiles Stage-2, Stage-2 compiles Stage-3; verify identical binaries }
program VerifyBootstrap;
var
  s2, s3: file of Byte;
  b2, b3: Byte;
  same: Boolean;
begin
  Assign(s2, 'STAGE2.EXE'); Reset(s2);
  Assign(s3, 'STAGE3.EXE'); Reset(s3);
  same := FileSize(s2) = FileSize(s3);
  while same and (not Eof(s2)) do
  begin
    Read(s2, b2); Read(s3, b3);
    if b2 <> b3 then same := False;
  end;
  Close(s2); Close(s3);
  WriteLn('Fixpoint match: ', same);
end.
