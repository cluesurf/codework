; nil represents an absent value in SKILL
procedure(displayName(nickname)
  if(null(nickname) then
    "guest"
  else
    nickname
  )
)

let((nickname nil)
  printf("%s\n" displayName(nickname))
)
