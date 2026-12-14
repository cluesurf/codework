FUNCTION UpdateScores()
   LOCAL hScores := { "ada" => 95, "lin" => 88, "sam" => 91 }

   hScores[ "lin" ] := 92
   RETURN hScores[ "lin" ]  // Returns 92
