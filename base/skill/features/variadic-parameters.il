; @rest packs all trailing arguments into a list
procedure(sumAll(@rest values)
  let(((total 0))
    foreach(v values
      total = total + v
    )
    total
  )
)

printf("%d\n" sumAll(1 2 3 4))
