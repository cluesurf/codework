// Install dependencies and build hello-demo with Delphi GetItCmd or Boss (boss.json):
// boss init && boss install && boss build
program HelloDemo;

{$APPTYPE CONSOLE}

const
  PackageName = 'hello-demo';

begin
  WriteLn('Built package: ', PackageName);
end.
