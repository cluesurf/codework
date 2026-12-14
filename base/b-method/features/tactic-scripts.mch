MACHINE AddZeroProof
ASSERTIONS
  !n.(n : NAT => n + 0 = n)
END

// Atelier B interactive prover rule discharged via pp(rp.1)
THEORY AddZeroRule IS
  bin(n + 0) == n
END
