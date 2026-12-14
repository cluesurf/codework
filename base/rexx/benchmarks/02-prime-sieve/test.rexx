/* Harness for Classic/Regina REXX prime sieve */
signal on novalue
numeric digits 18
parse arg raw_args

limit = 1000000
iterations = 1
saw_limit = 0
nargs = words(raw_args)
i = 1
do while i <= nargs
  tok = word(raw_args, i)
  if tok == "--iterations" & i < nargs then do
    iterations = word(raw_args, i + 1)
    i = i + 2
  end
  else if \saw_limit then do
    limit = tok
    saw_limit = 1
    i = i + 1
  end
  else i = i + 1
end
if \datatype(iterations, "W") | iterations < 1 then iterations = 1

res = ""
do iter = 1 to iterations
  res = "./code.rexx"(limit)
end
say res
exit 0
