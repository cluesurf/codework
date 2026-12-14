defmodule Csv do
  def format(values), do: Enum.join(values, ",")
end

defmodule Tsv do
  def format(values), do: Enum.join(values, "\t")
end

defmodule Namespaces do
  def main do
    {Csv.format(["a", "b"]), Tsv.format(["a", "b"])}
  end
end
