MAIN
  DEFINE first CHAR(10)
  DEFINE last CHAR(15)
  DEFINE full_name CHAR(30)

  LET first = "Ada"
  LET last = "Lovelace"
  LET full_name = first CLIPPED, " ", last CLIPPED
  DISPLAY full_name CLIPPED
END MAIN
