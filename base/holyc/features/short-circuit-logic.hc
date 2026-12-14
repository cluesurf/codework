I64 probe_count = 0;

Bool ProbeSideEffect()
{
  probe_count++;
  return TRUE;
}

Bool SafeDivides(I64 divisor, I64 dividend)
{
  return divisor != 0 && (dividend % divisor == 0);
}

Bool a = SafeDivides(0, 10);
Bool b = TRUE || ProbeSideEffect;
"a=%d b=%d probes=%d\n", a, b, probe_count;
