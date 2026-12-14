let
  scores = {
    ada = 95;
    lin = 88;
    sam = 91;
  };
  updated = scores // { lin = 92; };
  lookupUpdatedScore = name: updated.${name};
in
assert lookupUpdatedScore "lin" == 92;
assert lookupUpdatedScore "ada" == 95;
{
  inherit updated;
  lin = lookupUpdatedScore "lin";
  ada = lookupUpdatedScore "ada";
}
