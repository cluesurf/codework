import { min, max } from "stats"

def main() -> Void
  puts(min(3, 7))
  puts(max(3, 7))
  # Referencing abs(-3) fails compilation because abs was not imported.
end
