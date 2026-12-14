#include "hbclass.ch"

CREATE CLASS Printable
   METHOD PrintLabel() INLINE "label"
ENDCLASS

CREATE CLASS Serializable
   METHOD ToBytes() INLINE { 1, 2 }
ENDCLASS

CREATE CLASS Document INHERIT Printable, Serializable
ENDCLASS

PROCEDURE Main()
   LOCAL oDoc := Document():New()
   ? oDoc:PrintLabel(), Len( oDoc:ToBytes() )  // label 2
   RETURN
