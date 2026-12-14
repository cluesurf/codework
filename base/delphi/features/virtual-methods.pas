program VirtualMethods;

{$APPTYPE CONSOLE}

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
  Result := '...';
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
  Animals: TArray<TAnimal>;
  Animal: TAnimal;
begin
  Animals := [TDog.Create, TCat.Create];
  try
    for Animal in Animals do
      WriteLn(Animal.Sound);
  finally
    for Animal in Animals do
      Animal.Free;
  end;
end.
