/* Harness for Classic/Regina REXX hello world */
signal on novalue
parse arg raw_args

iterations = 1
words_count = words(raw_args)
i = 1
do while i <= words_count
  tok = word(raw_args, i)
  if tok == "--iterations" & i < words_count then do
    iterations = word(raw_args, i + 1)
    i = i + 2
  end
  else i = i + 1
end
if \datatype(iterations, "W") | iterations < 1 then iterations = 1

msg = ""
do iter = 1 to iterations
  msg = "./code.rexx"()
end
say msg
exit 0
