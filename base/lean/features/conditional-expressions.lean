def classify (temperature : Int) : String :=
  let tier :=
    if temperature >= 30 then "hot"
    else if temperature >= 15 then "mild"
    else "cold"
  tier

def hotTier : String := classify 32
def mildTier : String := classify 20
def coldTier : String := classify 5
