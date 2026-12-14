script_path =: > 1 { ARGV
script_dir =: ({.~ i:&'/') script_path
0!:0 < script_dir , '/code.ijs'

main =: 3 : 0
  args =. 2 }. ARGV
  pos =. 0 $ a:
  iters =. 1
  i =. 0
  while. i < # args do.
    if. ('--iterations' -: > i { args) *. (i + 1) < # args do.
      iters =. 1 >. 0 ". > (i + 1) { args
      i =. i + 2
    else.
      pos =. pos , i { args
      i =. i + 1
    end.
  end.
  limit =. 1000000
  if. 0 < # pos do.
    limit =. 0 ". > 0 { pos
  end.
  res =. 0 0 0
  k =. 0
  while. k < iters do.
    res =. sieve_primes limit
    k =. k + 1
  end.
  echo (": 0 { res) , ' ' , (": 1 { res) , ' ' , (": 2 { res)
  exit 0
)

main ''
