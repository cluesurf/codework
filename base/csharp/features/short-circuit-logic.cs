using System;

int probeCount = 0;

static bool SafeDivides(int divisor, int dividend) =>
    divisor != 0 && (dividend % divisor == 0);

bool ProbeSideEffect()
{
    probeCount++;
    return true;
}

bool divisible = SafeDivides(0, 10);
bool shortCircuited = true || ProbeSideEffect();
Console.WriteLine($"divisible={divisible}, skipped={shortCircuited}, probes={probeCount}");
