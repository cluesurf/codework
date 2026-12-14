{$mode objfpc}{$H+}
program EnumsDemo;

type
  TTrafficLight = (tlRed, tlYellow, tlGreen);

function NextLight(Light: TTrafficLight): TTrafficLight;
begin
  case Light of
    tlRed: Result := tlGreen;
    tlGreen: Result := tlYellow;
    tlYellow: Result := tlRed;
  end;
end;

begin
  WriteLn(NextLight(tlRed));
  WriteLn(NextLight(tlGreen));
  WriteLn(NextLight(tlYellow));
end.
