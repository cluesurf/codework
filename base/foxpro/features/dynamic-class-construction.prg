LOCAL src, greeter
TEXT TO src NOSHOW
  RETURN CREATEOBJECT("DynamicGreeter", "Ada")
  DEFINE CLASS DynamicGreeter AS Custom
    name = ""
    PROCEDURE Init(cName)
      THIS.name = cName
    ENDPROC
    FUNCTION greet()
      RETURN "hi from " + THIS.name
    ENDFUNC
  ENDDEFINE
ENDTEXT

greeter = EXECSCRIPT(src)
? greeter.greet()  && "hi from Ada"
