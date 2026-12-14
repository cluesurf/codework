def record_ping() -> Void
  puts("ping")
end

def main() -> Void
  done: Void = record_ping()
  _ = done
end
