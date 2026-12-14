program VirtualMethods;
type
  PAnimal = ^TAnimal;
  TAnimal = object
    constructor Init;
    function Sound: string; virtual;
  end;
  PDog = ^TDog;
  TDog = object(TAnimal) function Sound: string; virtual; end;
  PCat = ^TCat;
  TCat = object(TAnimal) function Sound: string; virtual; end;

constructor TAnimal.Init; begin end;
function TAnimal.Sound: string; begin Sound := '...'; end;
function TDog.Sound: string; begin Sound := 'woof'; end;
function TCat.Sound: string; begin Sound := 'meow'; end;

var
  pets: array[1..2] of PAnimal;
  i: Integer;
begin
  pets[1] := New(PDog, Init); pets[2] := New(PCat, Init);
  for i := 1 to 2 do WriteLn(pets[i]^.Sound);
  Dispose(pets[1]); Dispose(pets[2]);
end.
