STATIC s_nBase := 10

FUNCTION AddBase( nX )
   RETURN nX + s_nBase

FUNCTION Caller()
   LOCAL s_nBase := 100
   RETURN AddBase( 5 )  // Returns 15, ignoring caller local
