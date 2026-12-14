script_path =: > 1 { ARGV
script_dir =: ({.~ i:&'/') script_path
0!:0 < script_dir , '/code.ijs'

main =: 3 : 0
  args =. 2 }. ARGV
  iters =. 1
  i =. 0
  while. i < # args do.
    if. ('--iterations' -: > i { args) *. (i + 1) < # args do.
      iters =. 1 >. 0 ". > (i + 1) { args
      i =. i + 2
    else.
      i =. i + 1
    end.
  end.
  msg =. ''
  k =. 0
  while. k < iters do.
    msg =. greet ''
    k =. k + 1
  end.
  echo msg
  exit 0
)

main ''
