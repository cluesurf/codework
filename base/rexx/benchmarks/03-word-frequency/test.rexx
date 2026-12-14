/* Harness for ooREXX word frequency */
signal on novalue
parse arg raw_args

input_path = ""
top_n = 10
iterations = 1
pos_idx = 0
nargs = words(raw_args)
i = 1
do while i <= nargs
  tok = word(raw_args, i)
  if tok == "--iterations" & i < nargs then do
    iterations = word(raw_args, i + 1)
    i = i + 2
  end
  else do
    pos_idx = pos_idx + 1
    if pos_idx == 1 then input_path = tok
    else if pos_idx == 2 then top_n = tok
    i = i + 1
  end
end
if \datatype(iterations, "W") | iterations < 1 then iterations = 1

content = ""
if input_path \== "" then do
  fsize = stream(input_path, "C", "QUERY SIZE")
  if datatype(fsize, "W") & fsize > 0 then
    content = charin(input_path, 1, fsize)
  call stream input_path, "C", "CLOSE"
end

res = .nil
do iterations
  res = count_words(content)
end

entries = res[1]
total = res[2]
unique = res[3]
lim = min(top_n, unique)
do k = 1 to lim
  pair = entries[k]
  say pair[1] pair[2]
end
say "total" total "unique" unique
exit 0

::requires 'code.rexx'
