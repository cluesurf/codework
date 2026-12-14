namespace InterfacesDemo;

type
  IGreeter = public interface
    method Greet(name: String): String;
  end;

  FriendlyGreeter = public class(IGreeter)
  public
    method Greet(name: String): String;
    begin
      exit $"Hello, {name}!";
    end;
  end;

method Run: String;
begin
  var greeter: IGreeter := new FriendlyGreeter;
  exit greeter.Greet('Ada');
end;

end.
