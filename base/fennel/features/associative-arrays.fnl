(fn lookup-updated-score [name]
  (local scores {"ada" 95 "lin" 88 "sam" 91})
  (tset scores "lin" 92)
  (. scores name))

(print (lookup-updated-score "lin"))
(print (lookup-updated-score "ada"))
