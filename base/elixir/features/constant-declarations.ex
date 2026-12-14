defmodule ConstantDeclarations do
  @max_retries 3

  def total_attempts(extra) do
    @max_retries + extra
  end
end
