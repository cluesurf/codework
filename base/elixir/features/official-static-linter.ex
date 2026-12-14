# Run `mix credo --strict` to catch unused bindings and redundant comparisons.
defmodule LinterSample do
  def before_lint(flag) do
    temp = 5
    if flag == true, do: :enabled, else: :disabled
  end

  def after_lint(flag) do
    if flag, do: :enabled, else: :disabled
  end
end
