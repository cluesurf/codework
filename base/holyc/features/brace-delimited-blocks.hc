I64 Clamp(I64 value, I64 low, I64 high)
{
  if (value < low) {
    return low;
  } else if (value > high) {
    return high;
  } else {
    return value;
  }
}

"%d\n", Clamp(120, 0, 100);
