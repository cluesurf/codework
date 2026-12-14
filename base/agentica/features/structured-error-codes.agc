# Running `agentica check` on a type mismatch emits a stable prefixed diagnostic
# code (for example `TYPE_MISMATCH`) at the first failing front-end stage.
def parse_limit() -> Int
  limit: Int = 100
  # Assigning `limit = "abc"` stops type checking with a structured error code.
  limit
end

def main() -> Void
  puts(parse_limit())
end
