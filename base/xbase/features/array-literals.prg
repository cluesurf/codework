FUNCTION InspectPrimes()
   LOCAL aPrimes := { 2, 3, 5, 7, 11 }

   RETURN { Len( aPrimes ), aPrimes[ 1 ], ATail( aPrimes ) }  // { 5, 2, 11 }
