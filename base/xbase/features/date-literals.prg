FUNCTION LandingParts()
   LOCAL dLanding := 0d19690720
   LOCAL nYear    := Year( dLanding )
   LOCAL nMonth   := Month( dLanding )
   LOCAL nDay     := Day( dLanding )

   RETURN { nYear, nMonth, nDay }  // { 1969, 7, 20 }
