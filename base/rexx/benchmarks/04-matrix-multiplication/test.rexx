/* Harness for ooREXX matrix multiplication */
signal on novalue
numeric digits 17
parse arg raw_args

input_path = ""
iterations = 1
nargs = words(raw_args)
i = 1
do while i <= nargs
  tok = word(raw_args, i)
  if tok == "--iterations" & i < nargs then do
    iterations = word(raw_args, i + 1)
    i = i + 2
  end
  else if input_path == "" then do
    input_path = tok
    i = i + 1
  end
  else i = i + 1
end
if \datatype(iterations, "W") | iterations < 1 then iterations = 1

fsize = stream(input_path, "C", "QUERY SIZE")
raw_text = charin(input_path, 1, fsize)
call stream input_path, "C", "CLOSE"

n = word(raw_text, 1)
total = n * n
a = .array~new(total)
b = .array~new(total)
do idx = 1 to total
  a[idx] = word(raw_text, 1 + idx)
end
do idx = 1 to total
  b[idx] = word(raw_text, 1 + total + idx)
end

res = .nil
do iterations
  res = multiply_matrices(n, a, b)
end

say "size" res[1]
say "trace" format_fixed6(res[2])
say "sum" format_fixed6(res[3])
say "corners" format_fixed6(res[4]) format_fixed6(res[5]) format_fixed6(res[6])
exit 0

::requires 'code.rexx'
