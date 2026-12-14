FUNCTION FullName()
   LOCAL cFirst := "Ada   "
   LOCAL cLast  := "Lovelace"
   // '-' trims trailing spaces from left operand before joining
   LOCAL cFull  := cFirst - ( " " + cLast )

   RETURN cFull  // Returns "Ada Lovelace"
