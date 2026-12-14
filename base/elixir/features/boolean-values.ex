defmodule BooleanValues do
  def evaluate do
    is_ready = true
    has_error = false

    %{
      ready_and_clean: is_ready and not has_error,
      blocked_or_error: not is_ready or has_error,
      comparison_or: false or 3 > 5,
      true_is_boolean: is_boolean(true),
      one_is_boolean: is_boolean(1)
    }
  end
end
