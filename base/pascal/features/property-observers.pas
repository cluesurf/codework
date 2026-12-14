{$mode objfpc}{$H+}
program PropertyObservers;

uses
  Classes, SysUtils;

type
  TThermostat = class
  private
    FTargetTemperature: Integer;
    FLog: TStringList;
    procedure SetTargetTemperature(NewTemperature: Integer);
  public
    constructor Create(InitialTemperature: Integer);
    destructor Destroy; override;
    property TargetTemperature: Integer read FTargetTemperature write SetTargetTemperature;
    property Log: TStringList read FLog;
  end;

constructor TThermostat.Create(InitialTemperature: Integer);
begin
  FTargetTemperature := InitialTemperature;
  FLog := TStringList.Create;
end;

destructor TThermostat.Destroy;
begin
  FLog.Free;
  inherited Destroy;
end;

procedure TThermostat.SetTargetTemperature(NewTemperature: Integer);
begin
  FLog.Add(IntToStr(FTargetTemperature) + '->' + IntToStr(NewTemperature));
  FTargetTemperature := NewTemperature;
end;

var
  Thermostat: TThermostat;
begin
  Thermostat := TThermostat.Create(20);
  try
    Thermostat.TargetTemperature := 22;
    Thermostat.TargetTemperature := 19;
    WriteLn(Thermostat.Log.CommaText);
  finally
    Thermostat.Free;
  end;
end.
