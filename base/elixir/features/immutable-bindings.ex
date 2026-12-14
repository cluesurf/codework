defmodule ImmutableBindings do
  def next_port do
    port = 8080
    port + 1
  end

  def reject_rebinding(candidate) do
    port = 8080
    ^port = candidate
  end
end
