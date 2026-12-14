@0x9f2a0a9d312f51fc;

struct ClampBounds {
  low @0 :Int64;
  high @1 :Int64;
}

struct ClampResult {
  clamped @0 :Int64;
  branch :union {
    belowLow :group { floor @1 :Int64; }
    aboveHigh :group { ceiling @2 :Int64; }
    inRange :group { unchanged @3 :Int64; }
  }
}

interface RangeOps {
  clamp @0 (value :Int64, bounds :ClampBounds) -> (result :ClampResult);
}

const highCase :ClampResult = (clamped = 10, branch = (aboveHigh = (ceiling = 10)));
const lowCase :ClampResult = (clamped = 0, branch = (belowLow = (floor = 0)));
const midCase :ClampResult = (clamped = 7, branch = (inRange = (unchanged = 7)));
