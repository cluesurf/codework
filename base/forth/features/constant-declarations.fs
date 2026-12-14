\ CONSTANT binds a fixed compile-time value in the dictionary
3 constant max-retries

: total-attempts ( extra -- total )
  max-retries + ;

2 total-attempts . cr \ 5
