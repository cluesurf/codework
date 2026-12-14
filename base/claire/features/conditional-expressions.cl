[classifyTemp(temp:integer) : string ->
  let tier := (if (temp >= 30) "hot"
               else if (temp >= 15) "mild"
               else "cold") in
    tier]
