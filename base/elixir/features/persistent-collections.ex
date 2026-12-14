defmodule PersistentCollections do
  def derive_version(base, item) do
    next = base ++ [item]
    {base, next}
  end

  def example do
    derive_version([1, 2, 3], 4)
  end
end
