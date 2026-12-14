primitive Math
  """
  Numeric helper routines for integer arithmetic.
  """
  fun double(n: I64): I64 =>
    """
    Double an integer value.

    Parameters:
    * `n`: The integer value to double.

    Returns twice `n`.
    """
    n * 2

actor Main
  new create(env: Env) =>
    env.out.print(Math.double(6).string()) // 12
