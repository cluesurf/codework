defmodule SymbolLiterals do
  def compare_symbols do
    left = :ready
    right = :ready
    paused = :paused
    {left === right, left === paused}
  end
end
