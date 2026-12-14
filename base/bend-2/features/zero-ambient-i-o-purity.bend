import Base

# Pure modules expose no ambient clock, filesystem, or environment primitives.
def normalize_name(text: String) -> String:
  String.to_lower(String.trim(text))

def main() -> String:
  normalize_name(" Ada ")
