defmodule FinallyBlocks do
  def run_with_cleanup(should_fail, log_agent) do
    Agent.update(log_agent, &(&1 ++ ["open"]))

    try do
      if should_fail, do: raise(RuntimeError, "operation failed")
      :ok
    after
      Agent.update(log_agent, &(&1 ++ ["closed"]))
    end
  end
end
