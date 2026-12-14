defmodule Agents do
  def run_agent_adds(first, second) do
    {:ok, agent} = Agent.start_link(fn -> 0 end)
    Agent.cast(agent, &(&1 + first))
    Agent.cast(agent, &(&1 + second))
    result = Agent.get(agent, & &1)
    Agent.stop(agent)
    result
  end
end
