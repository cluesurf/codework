unit Counter;

interface

type
  TCounter = record
    Count: Integer;
  end;

function Zero: TCounter;
function Increment(const State: TCounter): TCounter;
function Value(const State: TCounter): Integer;

implementation

// Omitted from the interface section, so external callers cannot invoke Reset.
function Reset(const State: TCounter): TCounter;
begin
  Result.Count := 0;
end;

function Zero: TCounter;
begin
  Result.Count := 0;
end;

function Increment(const State: TCounter): TCounter;
begin
  Result.Count := State.Count + 1;
end;

function Value(const State: TCounter): Integer;
begin
  Result := State.Count;
end;

end.
