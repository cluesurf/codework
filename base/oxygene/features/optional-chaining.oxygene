namespace OptionalChainingDemo;

type
  Profile = public class
  public
    property City: nullable String;
  end;

  User = public class
  public
    property Profile: nullable Profile;
  end;

method CityOf(user: nullable User): String;
begin
  exit user:Profile:City ?? 'unknown';
end;

end.
