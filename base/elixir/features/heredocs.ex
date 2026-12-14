defmodule Heredocs do
  def query do
    """
    SELECT id
    FROM users
    """
  end

  def inspect_query do
    sql = query()
    lines = sql |> String.trim_trailing() |> String.split("\n")
    {lines, String.contains?(sql, "SQL")}
  end
end
