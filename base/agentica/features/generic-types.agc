def first_or_default[T](items: List[T], fallback: T) -> T
  if items.size == 0
    return fallback
  end
  items[0]
end

def main() -> Void
  puts(first_or_default([10, 20], 0))
  puts(first_or_default([], "none"))
end
