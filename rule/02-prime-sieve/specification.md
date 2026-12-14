# 02. Prime sieve

Implement the Sieve of Eratosthenes up to a CLI-supplied integer bound `N`.

## Command-line interface

```text
<program> [limit]
```

- `limit`: non-negative integer `N` (default `1000000`).

## Standard algorithm

1. If `N < 2`, print `0 0 0`.
2. Allocate a dense array of length `N + 1` initialized to prime (`1` / `true`), marking indices `0` and `1` non-prime.
3. For every integer `p` from `2` while `p * p <= N`: if `is_prime[p]` is set, mark multiples `m = p * p, p * p + p, ... <= N` as composite.
4. Scan `2..N` counting primes, recording the largest prime, and accumulating the exact 64-bit integer sum of primes.

## Required output

```text
<count> <last_prime> <sum>
```

Example for `N = 10`: `4 7 17`.
Example for `N = 1000000`: `78498 999983 37550402023`.

## Validation rules

1. Must accept arbitrary `N` including boundary values `0`, `1`, `2`, `10`, `1000`, `100000`, and `1000000`.
2. Exact integer equality on `count`, `last_prime`, and `sum`.
