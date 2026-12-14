defmodule JsonParser do
  def parse(_input), do: "json_ok"
end

defmodule TomlParser do
  def parse(_input), do: "toml_ok"
end

defmodule ImportAliases do
  alias JsonParser, as: Json
  alias TomlParser, as: Toml

  defdelegate parse_json(input), to: Json, as: :parse
  defdelegate parse_toml(input), to: Toml, as: :parse

  def demo do
    {parse_json("{}"), parse_toml("a = 1")}
  end
end
