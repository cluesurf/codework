classify:{[temperature]
  tier:$[temperature>=30;"hot";
         temperature>=15;"mild";
         "cold"]
  tier}

classify 32   / "hot"
classify 20   / "mild"
classify 5    / "cold"
