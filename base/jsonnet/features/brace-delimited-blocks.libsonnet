// Jsonnet uses curly-brace object scopes to group local bindings and fields.
{
  clamp(value, low, high):: {
    local bounded =
      if value < low then low
      else if value > high then high
      else value,
    result: bounded,
  }.result,

  above: self.clamp(15, 0, 10),   // 10
  below: self.clamp(-3, 0, 10),   // 0
  within: self.clamp(7, 0, 10),   // 7
}
