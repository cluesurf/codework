MACHINE Ackermann
CONSTANTS ack
PROPERTIES
  ack : (NAT * NAT) --> NAT &
  !n.(n : NAT => ack(0, n) = n + 1) &
  !m.(m : NAT1 => ack(m, 0) = ack(m - 1, 1)) &
  !(m, n).(m : NAT1 & n : NAT1 => ack(m, n) = ack(m - 1, ack(m, n - 1)))
ASSERTIONS
  // Lexicographic measure (m, n) strictly decreases on every recursive call
  !(m, n).(m : NAT1 & n : NAT1 => m - 1 < m & (m = m & n - 1 < n))
END
