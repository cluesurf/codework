defmodule ResultTypes do
  def parse_port(text) do
    case Integer.parse(text) do
      {port, ""} when port in 1..65_535 -> {:ok, port}
      {_port, ""} -> {:error, "out of range"}
      _ -> {:error, "invalid port"}
    end
  end
end
