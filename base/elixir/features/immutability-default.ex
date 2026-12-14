defmodule ImmutabilityDefault do
  def summary do
    base = 10
    next = base + 5
    {base, next}
  end
end
