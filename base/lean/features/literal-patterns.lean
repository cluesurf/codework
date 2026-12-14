def httpLabel : Nat → String
  | 200 => "ok"
  | 404 => "not_found"
  | 500 => "server_error"
  | _ => "other"

def okLabel : String := httpLabel 200
def missingLabel : String := httpLabel 404
def teapotLabel : String := httpLabel 418
