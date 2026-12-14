MODULE VirtualMethods;

TYPE
  Animal = OBJECT
  METHODS
    sound (): TEXT := BaseSound;
  END;

  Dog = Animal OBJECT OVERRIDES sound := DogSound; END;
  Cat = Animal OBJECT OVERRIDES sound := CatSound; END;

PROCEDURE BaseSound (<* UNUSED *> self: Animal): TEXT =
BEGIN RETURN "..."; END BaseSound;

PROCEDURE DogSound (<* UNUSED *> self: Dog): TEXT =
BEGIN RETURN "woof"; END DogSound;

PROCEDURE CatSound (<* UNUSED *> self: Cat): TEXT =
BEGIN RETURN "meow"; END CatSound;

VAR
  animals: ARRAY [0..1] OF Animal;
  sounds: ARRAY [0..1] OF TEXT;
BEGIN
  animals[0] := NEW (Dog);
  animals[1] := NEW (Cat);
  FOR i := FIRST (animals) TO LAST (animals) DO
    sounds[i] := animals[i].sound ();
  END;
END VirtualMethods.
