program ThreadLocalStorage;

{$APPTYPE CONSOLE}

uses
  System.Classes;

threadvar
  Counter: Integer;

type
  TIncrementThread = class(TThread)
  private
    FSteps: Integer;
    FFinalCount: Integer;
  protected
    procedure Execute; override;
  public
    constructor Create(Steps: Integer);
    property FinalCount: Integer read FFinalCount;
  end;

constructor TIncrementThread.Create(Steps: Integer);
begin
  FSteps := Steps;
  FreeOnTerminate := False;
  inherited Create(False);
end;

procedure TIncrementThread.Execute;
var
  I: Integer;
begin
  Counter := 0;
  for I := 1 to FSteps do
    Inc(Counter);
  FFinalCount := Counter;
end;

var
  ThreadA, ThreadB: TIncrementThread;
begin
  ThreadA := TIncrementThread.Create(3);
  ThreadB := TIncrementThread.Create(7);
  try
    ThreadA.WaitFor;
    ThreadB.WaitFor;
    WriteLn('A=', ThreadA.FinalCount, ' B=', ThreadB.FinalCount, ' main=', Counter);
  finally
    ThreadA.Free;
    ThreadB.Free;
  end;
end.
