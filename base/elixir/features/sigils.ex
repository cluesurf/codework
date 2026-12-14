defmodule Sigils do
  @count 2

  def summarize_sigils do
    scores = ~w(10 20) |> Enum.map(&String.to_integer/1)
    label = ~s(active)
    metadata = %{label => 1}
    if metadata["active"] == 1, do: @count + length(scores), else: 0
  end
end
