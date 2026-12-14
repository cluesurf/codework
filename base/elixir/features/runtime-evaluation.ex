defmodule RuntimeEvaluation do
  def evaluate(source) do
    {result, _bindings} = Code.eval_string(source)
    result
  end

  def examples do
    {evaluate("6 * 7"), evaluate("10 + 5 * 2")}
  end
end
