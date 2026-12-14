; foreach iterates over a list without manual indexing
let((words (total 0))
  words = list("ant" "bear" "cat")
  foreach(word words
    total = total + strlen(word)
  )
  printf("%d\n" total)
)
