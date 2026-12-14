string DisplayName(string nickname) {
   if (nickname == NULL) {
      return "guest";
   }
   return nickname;
}

void OnStart() {
   string nickname = NULL;
   Print(DisplayName(nickname), " / ", DisplayName(""), " / ", DisplayName("Ada"));
}
