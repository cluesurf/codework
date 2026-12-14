defmodule ShiftOperators do
  import Bitwise

  def evaluate do
    left_shifted = 3 <<< 2
    arithmetic_right = -16 >>> 2
    logical_right_32 = (-16 &&& 0xFFFFFFFF) >>> 2
    {left_shifted, arithmetic_right, logical_right_32}
  end
end
