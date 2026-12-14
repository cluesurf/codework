program EnumsDemo;
type
  TTrafficLight = (Red, Yellow, Green);

function NextLight(light: TTrafficLight): TTrafficLight;
begin
  case light of
    Red: NextLight := Green;
    Green: NextLight := Yellow;
    Yellow: NextLight := Red;
  end;
end;

var
  state: TTrafficLight;
begin
  state := NextLight(Red);
  WriteLn(Ord(state)); { Green = 2 }
end.
