LOCAL animals, item
animals = CREATEOBJECT("Collection")
animals.Add(CREATEOBJECT("Dog"))
animals.Add(CREATEOBJECT("Cat"))
FOR EACH item IN animals
  ? item.sound()  && "woof", then "meow"
ENDFOR

DEFINE CLASS Animal AS Custom
  FUNCTION sound()
    RETURN "..."
  ENDFUNC
ENDDEFINE

DEFINE CLASS Dog AS Animal
  FUNCTION sound()
    RETURN "woof"
  ENDFUNC
ENDDEFINE

DEFINE CLASS Cat AS Animal
  FUNCTION sound()
    RETURN "meow"
  ENDFUNC
ENDDEFINE
