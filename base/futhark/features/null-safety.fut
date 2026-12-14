type city_option = #some [8]u8 | #none

def find_city (code: [3]u8) : city_option =
  if code == "BKY" then #some "Berkeley" else #none

def city_or_unknown (code: [3]u8) : []u8 =
  match find_city code
  case #some city -> city
  case #none -> "unknown"

entry main : ([]u8, []u8) =
  (city_or_unknown "BKY", city_or_unknown "ZZZ")
