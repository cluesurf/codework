defmodule PrimeSieve do
  def main do
    limit =
      case System.argv() do
        [first | _] -> parse_int(first, 1_000_000)
        [] -> 1_000_000
      end

    if limit < 2 do
      IO.puts("0 0 0")
    else
      composites = :atomics.new(limit + 1, signed: false)
      :atomics.put(composites, 1, 1)
      :atomics.put(composites, 2, 1)

      sieve(composites, 2, limit)
      {count, last_prime, sum} = summarize(composites, 2, limit, 0, 0, 0)
      IO.puts("#{count} #{last_prime} #{sum}")
    end
  end

  defp parse_int(text, default) do
    case Integer.parse(text) do
      {value, ""} -> value
      _ -> default
    end
  end

  defp sieve(composites, p, limit) when p * p > limit do
    :ok
  end

  defp sieve(composites, p, limit) do
    if :atomics.get(composites, p + 1) == 0 do
      mark_multiples(composites, p * p, p, limit)
    end

    sieve(composites, p + 1, limit)
  end

  defp mark_multiples(_composites, multiple, _step, limit) when multiple > limit do
    :ok
  end

  defp mark_multiples(composites, multiple, step, limit) do
    :atomics.put(composites, multiple + 1, 1)
    mark_multiples(composites, multiple + step, step, limit)
  end

  defp summarize(_composites, index, limit, count, last_prime, sum) when index > limit do
    {count, last_prime, sum}
  end

  defp summarize(composites, index, limit, count, last_prime, sum) do
    if :atomics.get(composites, index + 1) == 0 do
      summarize(composites, index + 1, limit, count + 1, index, sum + index)
    else
      summarize(composites, index + 1, limit, count, last_prime, sum)
    end
  end
end

PrimeSieve.main()
