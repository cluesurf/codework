readonly record struct SieveResult(int Count, int LastPrime, long Sum);

static class Code
{
    public static SieveResult Sieve(int limit)
    {
        if (limit < 2)
        {
            return new SieveResult(0, 0, 0);
        }

        var isComposite = new bool[limit + 1];
        for (int p = 2; (long)p * p <= limit; p++)
        {
            if (!isComposite[p])
            {
                for (int m = p * p; m <= limit; m += p)
                {
                    isComposite[m] = true;
                }
            }
        }

        int count = 0;
        int lastPrime = 0;
        long sum = 0;
        for (int i = 2; i <= limit; i++)
        {
            if (!isComposite[i])
            {
                count++;
                lastPrime = i;
                sum += i;
            }
        }

        return new SieveResult(count, lastPrime, sum);
    }
}
