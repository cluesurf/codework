/* REXX routines read arbitrary argument counts with arg() and arg(i) */
say sum_all(1, 2, 3, 4)
say sum_all()
exit 0

sum_all: procedure
  total = 0
  do index = 1 to arg()
    total = total + arg(index)
  end
  return total
