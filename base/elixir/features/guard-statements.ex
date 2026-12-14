defmodule GuardStatements do
  def parse_username(raw) do
    with username when username != "" <- String.trim(raw) do
      "@" <> username
    else
      _ -> nil
    end
  end

  def examples do
    {parse_username("ada"), parse_username("")}
  end
end
