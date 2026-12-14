#xtranslate <aLeft> DIVIDES <aRight> => Divides( <aLeft>, <aRight> )

FUNCTION Divides( nA, nB )
   RETURN ( nB % nA ) == 0

PROCEDURE Main()
   LOCAL lResult := 3 DIVIDES 12
   ? lResult  // Prints .T.
   RETURN
