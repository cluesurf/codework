Code.require_file("code.exs", __DIR__)

defmodule PrimeSieveHarness do
  def main do
    limit =
      case System.argv() do
        [first | _] -> parse_int(first, 1_000_000)
        [] -> 1_000_000
      end

    {count, last_prime, sum} = PrimeSieve.solve(limit)
    IO.puts("#{count} #{last_prime} #{sum}")
  end

  defp parse_int(text, default) do
    case Integer.parse(text) do
      {value, ""} -> value
      _ -> default
    end
  end
end

PrimeSieveHarness.main()
