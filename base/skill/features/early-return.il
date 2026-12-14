; prog and return exit immediately on the first even element
procedure(firstEven(nums)
  prog((item)
    foreach(item nums
      when(mod(item 2) == 0
        return(item)
      )
    )
    return(-1)
  )
)

printf("%d\n" firstEven(list(3 7 8 10)))
