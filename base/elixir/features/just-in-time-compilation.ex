defmodule JustInTimeCompilation do
  def sum_step(0, accumulator), do: accumulator

  def sum_step(number, accumulator) when number > 0 do
    sum_step(number - 1, accumulator + number)
  end

  def run_with_jit_report do
    total = sum_step(100_000, 0)
    emulator_flavor = :erlang.system_info(:emu_flavor)
    {total, emulator_flavor}
  end
end
