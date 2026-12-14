# Uses `stream_data` (`ExUnitProperties`) for generation and shrinking.
defmodule ReversePropertyTest do
  use ExUnit.Case
  use ExUnitProperties

  property "reversing a list twice restores the original list" do
    check all items <- list_of(integer()), max_runs: 100 do
      assert Enum.reverse(Enum.reverse(items)) == items
    end
  end
end
