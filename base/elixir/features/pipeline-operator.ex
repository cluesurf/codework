defmodule PipelineOperator do
  def normalize_name(raw) do
    raw
    |> String.trim()
    |> String.split()
    |> Enum.map_join(" ", &String.capitalize/1)
  end
end
