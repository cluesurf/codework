PRO Animal__define
  COMPILE_OPT idl2
  void = { Animal, kind: 'animal' }
END

FUNCTION Animal::Sound
  COMPILE_OPT idl2
  RETURN, '...'
END

PRO Dog__define
  COMPILE_OPT idl2
  void = { Dog, INHERITS Animal }
END

FUNCTION Dog::Sound
  COMPILE_OPT idl2
  RETURN, 'woof'
END

PRO Cat__define
  COMPILE_OPT idl2
  void = { Cat, INHERITS Animal }
END

FUNCTION Cat::Sound
  COMPILE_OPT idl2
  RETURN, 'meow'
END

COMPILE_OPT idl2
animals = [OBJ_NEW('Dog'), OBJ_NEW('Cat')]
sounds = [animals[0].Sound(), animals[1].Sound()]
PRINT, sounds
END
