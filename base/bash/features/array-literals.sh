#!/usr/bin/env bash

primes=(2 3 5 7 11)

printf '(%d, %d, %d)\n' "${#primes[@]}" "${primes[0]}" "${primes[-1]}"
