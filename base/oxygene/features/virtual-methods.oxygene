namespace VirtualDemo;

type
  Animal = public class
  public
    method Sound: String; virtual; begin exit '...'; end;
  end;

  Dog = public class(Animal)
  public
    method Sound: String; override; begin exit 'woof'; end;
  end;

  Cat = public class(Animal)
  public
    method Sound: String; override; begin exit 'meow'; end;
  end;

method Run: array of String;
begin
  var pets: array of Animal := [new Dog, new Cat];
  exit [pets[0].Sound, pets[1].Sound];
end;

end.
