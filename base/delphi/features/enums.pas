program EnumsDemo;

{$APPTYPE CONSOLE}
{$SCOPEDENUMS ON}

type
  TTrafficLight = (Red, Yellow, Green);

function NextLight(Light: TTrafficLight): TTrafficLight;
begin
  case Light of
    TTrafficLight.Red: Result := TTrafficLight.Green;
    TTrafficLight.Green: Result := TTrafficLight.Yellow;
  else
    Result := TTrafficLight.Red;
  end;
end;

function LightName(Light: TTrafficLight): string;
begin
  case Light of
    TTrafficLight.Red: Result := 'Red';
    TTrafficLight.Yellow: Result := 'Yellow';
  else
    Result := 'Green';
  end;
end;

begin
  WriteLn(LightName(NextLight(TTrafficLight.Red)));
  WriteLn(LightName(NextLight(TTrafficLight.Green)));
  WriteLn(LightName(NextLight(TTrafficLight.Yellow)));
end.
