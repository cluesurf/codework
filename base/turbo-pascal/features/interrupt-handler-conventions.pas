{$F+}
program InterruptHandler;
uses
  Dos;
var
  TickCount: LongInt;

procedure TimerInterruptHandler(Flags, CS, IP, AX, BX, CX, DX, SI, DI, DS, ES, BP: Word); interrupt;
begin
  Inc(TickCount);
end;

begin
  TickCount := 0;
  SetIntVec($1C, @TimerInterruptHandler);
end.
