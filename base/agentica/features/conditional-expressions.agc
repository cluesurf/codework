def temp_tier(temp: Int) -> String
  tier = if temp >= 30
    "hot"
  else
    if temp >= 15
      "mild"
    else
      "cold"
    end
  end
  tier
end

def main() -> Void
  puts(temp_tier(22))
end
