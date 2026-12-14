def findCity($code):
  if $code == "BKY" then "Berkeley" else null end;

def resolveCity($code):
  findCity($code) // "unknown";

[resolveCity("BKY"), resolveCity("ZZZ")]
