U8 *DisplayName(U8 *nickname)
{
  if (nickname == NULL)
    return "guest";
  return nickname;
}

U8 *nickname = NULL;
"%s\n", DisplayName(nickname);
"%s\n", DisplayName("Ada");
