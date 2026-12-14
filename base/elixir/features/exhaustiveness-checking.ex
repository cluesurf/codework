defmodule ExhaustivenessChecking do
  @type traffic_light :: :red | :yellow | :green

  @spec next_light(traffic_light()) :: traffic_light()
  def next_light(:red), do: :green
  def next_light(:green), do: :yellow
  def next_light(:yellow), do: :red
end
