def findCity : String → Option String
  | "BKY" => some "Berkeley"
  | _ => none

def cityOrUnknown (code : String) : String :=
  (findCity code).getD "unknown"
