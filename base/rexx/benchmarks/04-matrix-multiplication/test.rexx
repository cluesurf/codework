/* Harness for Classic/Regina REXX matrix multiplication */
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
flat_text = space(translate(raw_text, "   ", "0A0D09"x))

res = ""
do iter = 1 to iterations
  res = "./code.rexx"(flat_text)
end
say res
exit 0
