/* Dense i-k-j matrix multiplication in Classic/Regina REXX */
signal on novalue
numeric digits 17
parse arg flat_text

parse var flat_text n rest
total = n * n

do idx = 1 to total
  parse var rest a.idx rest
end
do idx = 1 to total
  parse var rest b.idx rest
end

c. = 0

do i = 0 to n - 1
  row_i = i * n
  do k = 0 to n - 1
    a_idx = row_i + k + 1
    aik = a.a_idx
    row_k = k * n
    do j = 0 to n - 1
      c_idx = row_i + j + 1
      b_idx = row_k + j + 1
      c.c_idx = c.c_idx + aik * b.b_idx
    end
  end
end

trace_val = 0
do i = 0 to n - 1
  diag = i * n + i + 1
  trace_val = trace_val + c.diag
end

sum_val = 0
do idx = 1 to total
  sum_val = sum_val + c.idx
end

mid = n % 2
mid_idx = mid * n + mid + 1
lf = d2c(10)

out = "size" n || lf
out = out || "trace" format_fixed6(trace_val) || lf
out = out || "sum" format_fixed6(sum_val) || lf
out = out || "corners" format_fixed6(c.1) format_fixed6(c.mid_idx) format_fixed6(c.total)
return out

format_fixed6: procedure
  numeric digits 17
  parse arg val
  s = strip(format(val, , 6))
  if s == "-0.000000" then s = "0.000000"
  return s
