MODULE VirtualMethods;

  TYPE
    Animal* = POINTER TO EXTENSIBLE RECORD END;
    Dog* = POINTER TO RECORD (Animal) END;
    Cat* = POINTER TO RECORD (Animal) END;

  PROCEDURE (a: Animal) Sound* (OUT out: ARRAY OF CHAR), NEW, EXTENSIBLE;
  BEGIN out := "..." END Sound;

  PROCEDURE (d: Dog) Sound* (OUT out: ARRAY OF CHAR);
  BEGIN out := "woof" END Sound;

  PROCEDURE (c: Cat) Sound* (OUT out: ARRAY OF CHAR);
  BEGIN out := "meow" END Sound;

  PROCEDURE Collect* (OUT first, second: ARRAY OF CHAR);
    VAR pets: ARRAY 2 OF Animal; d: Dog; c: Cat;
  BEGIN
    NEW(d); NEW(c); pets[0] := d; pets[1] := c;
    pets[0].Sound(first); pets[1].Sound(second)
  END Collect;

END VirtualMethods.
