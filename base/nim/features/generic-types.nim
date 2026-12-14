proc firstOrDefault[T](items: openArray[T], fallback: T): T =
  if items.len > 0: items[0]
  else: fallback

echo firstOrDefault([10, 20], 0)
echo firstOrDefault(newSeq[string](), "none")
