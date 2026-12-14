#include "hbclass.ch"

CREATE CLASS Animal
   METHOD Sound() INLINE "..."
ENDCLASS

CREATE CLASS Dog INHERIT Animal
   METHOD Sound() INLINE "woof"
ENDCLASS

CREATE CLASS Cat INHERIT Animal
   METHOD Sound() INLINE "meow"
ENDCLASS

PROCEDURE Main()
   LOCAL aPets := { Dog():New(), Cat():New() }
   LOCAL oPet
   FOR EACH oPet IN aPets
      ? oPet:Sound()  // Prints woof then meow
   NEXT
   RETURN
