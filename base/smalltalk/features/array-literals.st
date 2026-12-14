Eval [
    | primes summary |
    primes := #(2 3 5 7 11).
    summary := Array with: primes size with: primes first with: primes last.
    Transcript show: summary printString; cr.
]
