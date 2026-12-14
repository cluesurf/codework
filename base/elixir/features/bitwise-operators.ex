defmodule BitwiseOperators do
  import Bitwise

  def evaluate do
    mask_a = 0b1100
    mask_b = 0b1010

    %{
      and_bits: mask_a &&& mask_b,
      or_bits: mask_a ||| mask_b,
      xor_bits: mask_a ^^^ mask_b,
      not_four_bits: ~~~mask_a &&& 0b1111
    }
  end
end
