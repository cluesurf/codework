---- MODULE ClampBounds ----
EXTENDS Integers
(* --algorithm Clamp {
  variables value = 12, low = 0, high = 10, result = 0;
  {
    Check: if (value < low) {
      result := low;
    } else if (value > high) {
      result := high;
    } else {
      result := value;
    }
  }
} *)
====
