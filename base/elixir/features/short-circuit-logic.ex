defmodule ShortCircuitLogic do
  def safe_divides?(divisor, dividend) do
    divisor != 0 and rem(dividend, divisor) == 0
  end

  def probe_demo do
    {:ok, counter} = Agent.start_link(fn -> 0 end)

    probe_side_effect = fn ->
      Agent.update(counter, &(&1 + 1))
      true
    end

    outcome = true or probe_side_effect.()
    probe_count = Agent.get(counter, & &1)
    Agent.stop(counter)
    {safe_divides?(0, 10), outcome, probe_count}
  end
end
