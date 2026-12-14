defmodule PrimeSieve do
  def solve(limit) when limit < 2 do
    {0, 0, 0}
  end

  def solve(limit) do
    composites = :atomics.new(limit + 1, signed: false)
    :atomics.put(composites, 1, 1)
    :atomics.put(composites, 2, 1)

    sieve(composites, 2, limit)
    summarize(composites, 2, limit, 0, 0, 0)
  end

  defp sieve(_composites, p, limit) when p * p > limit do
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
