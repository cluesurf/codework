{$mode objfpc}{$H+}
program VirtualMethods;

type
  TAnimal = class
  public
    function Sound: string; virtual;
  end;

  TDog = class(TAnimal)
  public
    function Sound: string; override;
  end;

  TCat = class(TAnimal)
  public
    function Sound: string; override;
  end;

function TAnimal.Sound: string;
begin
  Result := 'silent';
end;

function TDog.Sound: string;
begin
  Result := 'woof';
end;

function TCat.Sound: string;
begin
  Result := 'meow';
end;

var
  Animals: array[0..1] of TAnimal;
  Index: Integer;
begin
  Animals[0] := TDog.Create;
  Animals[1] := TCat.Create;
  try
    for Index := Low(Animals) to High(Animals) do
      WriteLn(Animals[Index].Sound);
  finally
    Animals[0].Free;
    Animals[1].Free;
  end;
end.
