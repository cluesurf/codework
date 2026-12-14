defmodule Splicing do
  def splice_middle(middle) do
    quoted = quote(do: [1, unquote_splicing(middle), 5])
    {result, _bindings} = Code.eval_quoted(quoted)
    result
  end

  def examples do
    {splice_middle([2, 3, 4]), splice_middle([])}
  end
end
