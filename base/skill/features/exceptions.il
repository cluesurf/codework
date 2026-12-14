; Raise errors with error() and catch them via errset()
procedure(parsePositive(text)
  let((n)
    n = atoi(text)
    when(n <= 0
      error("Expected positive integer: %s" text)
    )
    n
  )
)

procedure(safeParse(text)
  let((res)
    res = errset(parsePositive(text))
    if(res car(res) 0)
  )
)

printf("neg=%d pos=%d\n" safeParse("-4") safeParse("12"))
