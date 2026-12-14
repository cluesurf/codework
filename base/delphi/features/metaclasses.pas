program MetaclassesDemo;

{$APPTYPE CONSOLE}

uses
  System.Generics.Collections;

type
  TPlugin = class;
  TRegistryMeta = class of TPlugin;

  TPlugin = class
  public
    class var Registry: TList<string>;
    class constructor Create;
    class destructor Destroy;
    class procedure RegisterPlugin(Meta: TRegistryMeta);
  end;

  PluginA = class(TPlugin)
  public
    class constructor Create;
  end;

  PluginB = class(TPlugin)
  public
    class constructor Create;
  end;

class constructor TPlugin.Create;
begin
  Registry := TList<string>.Create;
end;

class destructor TPlugin.Destroy;
begin
  Registry.Free;
end;

class procedure TPlugin.RegisterPlugin(Meta: TRegistryMeta);
begin
  Registry.Add(Meta.ClassName);
end;

class constructor PluginA.Create;
begin
  RegisterPlugin(Self);
end;

class constructor PluginB.Create;
begin
  RegisterPlugin(Self);
end;

var
  KnownClasses: TArray<TRegistryMeta>;
  Name: string;
begin
  KnownClasses := [PluginA, PluginB];
  WriteLn('classes=', Length(KnownClasses));
  for Name in TPlugin.Registry do
    WriteLn(Name);
end.
