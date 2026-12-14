defmodule ErrorPropagation do
  @spec parse_port(String.t()) :: {:ok, integer()} | {:error, String.t()}
  def parse_port(raw) do
    case Integer.parse(raw) do
      {port, ""} -> {:ok, port}
      _ -> {:error, "invalid port"}
    end
  end

  @spec check_privileged(integer()) :: {:ok, integer()} | {:error, String.t()}
  def check_privileged(port) when port < 1024, do: {:error, "privileged port"}
  def check_privileged(port), do: {:ok, port}

  @spec open_port(String.t()) :: {:ok, integer()} | {:error, String.t()}
  def open_port(raw) do
    with {:ok, port} <- parse_port(raw),
         {:ok, allowed} <- check_privileged(port) do
      {:ok, allowed}
    end
  end
end
