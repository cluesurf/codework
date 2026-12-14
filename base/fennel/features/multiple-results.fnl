(fn divmod [dividend divisor]
  (values (// dividend divisor) (% dividend divisor)))

(local (quotient remainder) (divmod 17 5))
(print quotient remainder)
