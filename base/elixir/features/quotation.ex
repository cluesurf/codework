defmodule Quotation do
  def inspect_quoted_form do
    form = quote(do: 1 + 2)
    {operator, _metadata, arguments} = form
    {operator, tuple_size(form), arguments}
  end
end
