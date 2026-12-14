PROCEDURE Main()
   LOCAL aMatches := {}
   DBCreate( "mem:orders", { { "ID", "N", 6, 0 }, { "CUSTOMER", "C", 20, 0 }, { "AMOUNT", "N", 10, 2 } } )
   USE mem:orders NEW ALIAS orders
   INDEX ON id TAG by_id
   INDEX ON customer TAG by_cust
   APPEND BLANK ; REPLACE id WITH 1, customer WITH "Maya", amount WITH 45.00
   APPEND BLANK ; REPLACE id WITH 2, customer WITH "Liam", amount WITH 30.00
   APPEND BLANK ; REPLACE id WITH 3, customer WITH "Maya", amount WITH 80.00
   ORDSETFOCUS( "by_cust" )
   IF DBSeek( "Maya" )
      DO WHILE ! Eof() .AND. Trim( orders->customer ) == "Maya"
         AAdd( aMatches, orders->amount )
         DBSkip()
      ENDDO
   ENDIF
   ? Len( aMatches ), aMatches[ 1 ], aMatches[ 2 ] // 2 45.00 80.00
   RETURN
