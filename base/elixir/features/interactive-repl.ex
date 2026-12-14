# Inside `iex`, bindings persist across interactive prompts:
# iex(1)> x = 21
# iex(2)> x * 2
# 42
defmodule InteractiveRepl do
  def evaluate_session do
    {_first, bindings} = Code.eval_string("x = 21", [])
    {result, _updated} = Code.eval_string("x * 2", bindings)
    result
  end
end
