program ThreadsDemo;

{$APPTYPE CONSOLE}

uses
  System.Classes;

type
  TSumThread = class(TThread)
  private
    FValues: TArray<Integer>;
    FResultSlot: PInteger;
  protected
    procedure Execute; override;
  public
    constructor Create(const AValues: TArray<Integer>; AResultSlot: PInteger);
  end;

constructor TSumThread.Create(const AValues: TArray<Integer>; AResultSlot: PInteger);
begin
  FValues := AValues;
  FResultSlot := AResultSlot;
  FreeOnTerminate := False;
  inherited Create(False);
end;

procedure TSumThread.Execute;
var
  Value, Total: Integer;
begin
  Total := 0;
  for Value in FValues do
    Inc(Total, Value);
  FResultSlot^ := Total;
end;

var
  Slots: array[0..1] of Integer;
  ThreadA, ThreadB: TSumThread;
begin
  ThreadA := TSumThread.Create([1, 2, 3], @Slots[0]);
  ThreadB := TSumThread.Create([4, 5, 6], @Slots[1]);
  try
    ThreadA.WaitFor;
    ThreadB.WaitFor;
    WriteLn(Slots[0] + Slots[1]);
  finally
    ThreadA.Free;
    ThreadB.Free;
  end;
end.
