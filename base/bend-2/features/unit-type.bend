type Unit:
  case UnitVal:

def record_ping() -> Unit:
  UnitVal{}

def verify_unit() -> Bool:
  done = record_ping()
  match done:
    case UnitVal{}:
      True{}

def main() -> Bool:
  verify_unit()
