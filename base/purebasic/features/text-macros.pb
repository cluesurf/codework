EnableExplicit

Macro MAX_VALUE(a, b)
  (Bool((a) > (b)) * (a) + Bool((a) <= (b)) * (b))
EndMacro

Debug MAX_VALUE(10, 25)
Debug MAX_VALUE(3 + 4, 6)
