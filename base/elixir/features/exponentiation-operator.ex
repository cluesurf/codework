defmodule ExponentiationOperator do
  def powers do
    %{
      three_to_four: 3 ** 4,
      right_grouped: 2 ** (3 ** 2),
      left_associated: 2 ** 3 ** 2,
      negated_power: -2 ** 2
    }
  end
end
