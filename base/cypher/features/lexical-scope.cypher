WITH 10 AS base
CALL (base) {
  WITH 5 AS x, base
  RETURN x + base AS fromOuter
}
WITH 100 AS base, fromOuter
RETURN fromOuter AS addBaseResult, base AS callerBase;
