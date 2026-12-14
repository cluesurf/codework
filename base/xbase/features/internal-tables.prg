PROCEDURE Main()
   LOCAL aStruct := { { "ID", "N", 4, 0 }, { "CUSTOMER", "C", 20, 0 }, { "AMOUNT", "N", 8, 2 } }
   dbCreate( "mem:orders", aStruct, "DBFCDX" )
   USE "mem:orders" VIA "DBFCDX" NEW
   INDEX ON FIELD->ID TAG BYID
   INDEX ON Upper( FIELD->CUSTOMER ) TAG BYCUST
   dbAppend(); FIELD->ID := 1; FIELD->CUSTOMER := "Maya"; FIELD->AMOUNT := 45.00
   dbAppend(); FIELD->ID := 2; FIELD->CUSTOMER := "Liam"; FIELD->AMOUNT := 30.00
   dbAppend(); FIELD->ID := 3; FIELD->CUSTOMER := "Maya"; FIELD->AMOUNT := 75.00
   ordSetFocus( "BYCUST" )
   dbSeek( "MAYA" )
   DO WHILE ! EOF() .AND. Upper( Trim( FIELD->CUSTOMER ) ) == "MAYA"
      ? FIELD->ID, FIELD->AMOUNT
      SKIP
   ENDDO
   RETURN
