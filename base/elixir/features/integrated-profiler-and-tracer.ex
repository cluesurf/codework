# Or run `mix profile.eprof -e "ProfilerDemo.fib(30)"` from the CLI.
defmodule ProfilerDemo do
  def fib(0), do: 0
  def fib(1), do: 1
  def fib(number), do: fib(number - 1) + fib(number - 2)

  def profile_fib do
    :eprof.start()
    {:ok, result} = :eprof.profile(fn -> fib(30) end)
    :eprof.analyze(:total)
    :eprof.stop()
    result
  end
end
