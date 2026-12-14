#xtranslate <a> DIVIDES <b> => Divides( <a>, <b> )

FUNCTION Divides( nA, nB )
   RETURN ( nB % nA ) == 0

PROCEDURE Main()
   LOCAL lResult := 3 DIVIDES 12
   ? lResult // .T.
   RETURN
