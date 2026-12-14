def Option (A : Type) : Type := data [
| none.
| some. (val : A)
]

def findCity (code : String) : Option String := match eqString code "BKY" [
| true. => some. "Berkeley"
| false. => none.
]

def lookupCity (code : String) : String := match findCity code [
| some. city => city
| none. => "unknown"
]

def found : String := lookupCity "BKY"
def fallback : String := lookupCity "ZZZ"
