defmodule HomoiconicForms do
  def transform_and_eval do
    form = quote(do: 2 + 3)
    {operator, metadata, arguments} = form
    multiplied = {:*, metadata, arguments}
    {result, _bindings} = Code.eval_quoted(multiplied)
    {operator, result}
  end
end
