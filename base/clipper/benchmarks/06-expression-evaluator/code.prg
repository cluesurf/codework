// S-expression evaluator with BEGIN SEQUENCE structured errors in Clipper 5.x
STATIC FUNCTION FormatFixed6( nVal )
   LOCAL nClean := IIf( Abs( nVal ) < 0.000000000001, 0.0, nVal )
   LOCAL cText := LTrim( Str( nClean, 24, 6 ) )
   IF cText == "-0.000000"
      RETURN "0.000000"
   ENDIF
   RETURN cText

STATIC FUNCTION IsDigits( cText )
   LOCAL nLen := Len( cText )
   LOCAL nI, nC
   IF nLen == 0
      RETURN .F.
   ENDIF
   FOR nI := 1 TO nLen
      nC := Asc( SubStr( cText, nI, 1 ) )
      IF nC < 48 .OR. nC > 57
         RETURN .F.
      ENDIF
   NEXT
   RETURN .T.

STATIC FUNCTION IsNumberTok( cTok )
   LOCAL cBody, nDot, cWhole, cFrac
   IF Empty( cTok )
      RETURN .F.
   ENDIF
   cBody := IIf( Left( cTok, 1 ) == "-", SubStr( cTok, 2 ), cTok )
   nDot := At( ".", cBody )
   IF nDot == 0
      RETURN IsDigits( cBody )
   ENDIF
   cWhole := Left( cBody, nDot - 1 )
   cFrac := SubStr( cBody, nDot + 1 )
   IF At( ".", cFrac ) > 0
      RETURN .F.
   ENDIF
   RETURN IsDigits( cWhole ) .AND. IsDigits( cFrac )

STATIC FUNCTION IsIdent( cTok )
   LOCAL nLen := Len( cTok )
   LOCAL nI, nC
   IF nLen == 0
      RETURN .F.
   ENDIF
   nC := Asc( Left( cTok, 1 ) )
   IF ! ( ( nC >= 65 .AND. nC <= 90 ) .OR. ( nC >= 97 .AND. nC <= 122 ) .OR. nC == 95 )
      RETURN .F.
   ENDIF
   FOR nI := 2 TO nLen
      nC := Asc( SubStr( cTok, nI, 1 ) )
      IF ! ( ( nC >= 65 .AND. nC <= 90 ) .OR. ( nC >= 97 .AND. nC <= 122 ) .OR. ( nC >= 48 .AND. nC <= 57 ) .OR. nC == 95 )
         RETURN .F.
      ENDIF
   NEXT
   RETURN .T.

STATIC FUNCTION Tokenize( cLine )
   LOCAL aToks := {}
   LOCAL nLen := Len( cLine )
   LOCAL nI := 1
   LOCAL nStart, nC

   DO WHILE nI <= nLen
      nC := Asc( SubStr( cLine, nI, 1 ) )
      IF nC == 32 .OR. nC == 9 .OR. nC == 13 .OR. nC == 10
         nI += 1
      ELSEIF nC == 40 .OR. nC == 41
         AAdd( aToks, Chr( nC ) )
         nI += 1
      ELSE
         nStart := nI
         DO WHILE nI <= nLen
            nC := Asc( SubStr( cLine, nI, 1 ) )
            IF nC == 32 .OR. nC == 9 .OR. nC == 13 .OR. nC == 10 .OR. nC == 40 .OR. nC == 41
               EXIT
            ENDIF
            nI += 1
         ENDDO
         AAdd( aToks, SubStr( cLine, nStart, nI - nStart ) )
      ENDIF
   ENDDO
   RETURN aToks

STATIC FUNCTION EvalExpr( aToks, aState, aEnv )
   LOCAL nLen := Len( aToks )
   LOCAL cTok, cHead, cIdent, cFn, nK, nVal, nOut, nExp, aArgs, aChild

   IF aState[ 1 ] > nLen
      BREAK( "syntax_error" )
   ENDIF
   cTok := aToks[ aState[ 1 ] ]
   aState[ 1 ] += 1

   IF cTok == ")"
      BREAK( "syntax_error" )
   ENDIF

   IF ! ( cTok == "(" )
      IF IsNumberTok( cTok )
         RETURN Val( cTok )
      ENDIF
      IF IsIdent( cTok )
         FOR nK := Len( aEnv ) TO 1 STEP -1
            IF aEnv[ nK ][ 1 ] == cTok
               RETURN aEnv[ nK ][ 2 ]
            ENDIF
         NEXT
         BREAK( "unbound_variable" )
      ENDIF
      BREAK( "syntax_error" )
   ENDIF

   IF aState[ 1 ] > nLen .OR. aToks[ aState[ 1 ] ] == ")"
      BREAK( "syntax_error" )
   ENDIF
   cHead := aToks[ aState[ 1 ] ]
   aState[ 1 ] += 1

   IF cHead == "let"
      IF aState[ 1 ] > nLen
         BREAK( "syntax_error" )
      ENDIF
      cIdent := aToks[ aState[ 1 ] ]
      aState[ 1 ] += 1
      IF ! IsIdent( cIdent )
         BREAK( "syntax_error" )
      ENDIF
      nVal := EvalExpr( aToks, aState, aEnv )
      aChild := AClone( aEnv )
      AAdd( aChild, { cIdent, nVal } )
      nOut := EvalExpr( aToks, aState, aChild )
      IF aState[ 1 ] > nLen .OR. ! ( aToks[ aState[ 1 ] ] == ")" )
         BREAK( "syntax_error" )
      ENDIF
      aState[ 1 ] += 1
      RETURN nOut
   ENDIF

   IF cHead == "call"
      IF aState[ 1 ] > nLen
         BREAK( "syntax_error" )
      ENDIF
      cFn := aToks[ aState[ 1 ] ]
      aState[ 1 ] += 1
      IF ! IsIdent( cFn )
         BREAK( "syntax_error" )
      ENDIF
      aArgs := {}
      DO WHILE aState[ 1 ] <= nLen .AND. ! ( aToks[ aState[ 1 ] ] == ")" )
         AAdd( aArgs, EvalExpr( aToks, aState, aEnv ) )
      ENDDO
      IF aState[ 1 ] > nLen .OR. ! ( aToks[ aState[ 1 ] ] == ")" )
         BREAK( "syntax_error" )
      ENDIF
      aState[ 1 ] += 1

      IF cFn == "abs"
         nExp := 1
      ELSEIF cFn == "min" .OR. cFn == "max" .OR. cFn == "pow"
         nExp := 2
      ELSEIF cFn == "clamp"
         nExp := 3
      ELSE
         BREAK( "unknown_function" )
      ENDIF

      IF Len( aArgs ) != nExp
         BREAK( "arity_mismatch" )
      ENDIF

      IF cFn == "abs"
         nOut := Abs( aArgs[ 1 ] )
      ELSEIF cFn == "min"
         nOut := Min( aArgs[ 1 ], aArgs[ 2 ] )
      ELSEIF cFn == "max"
         nOut := Max( aArgs[ 1 ], aArgs[ 2 ] )
      ELSEIF cFn == "pow"
         IF ( aArgs[ 1 ] == 0 .AND. aArgs[ 2 ] < 0 ) .OR. ( aArgs[ 1 ] < 0 .AND. aArgs[ 2 ] != Int( aArgs[ 2 ] ) )
            BREAK( "division_by_zero" )
         ENDIF
         nOut := aArgs[ 1 ] ^ aArgs[ 2 ]
      ELSE
         nOut := Min( Max( aArgs[ 1 ], aArgs[ 2 ] ), aArgs[ 3 ] )
      ENDIF
      IF ( nOut - nOut ) != 0
         BREAK( "division_by_zero" )
      ENDIF
      RETURN nOut
   ENDIF

   IF cHead == "neg" .OR. cHead == "+" .OR. cHead == "-" .OR. cHead == "*" .OR. cHead == "/"
      aArgs := {}
      DO WHILE aState[ 1 ] <= nLen .AND. ! ( aToks[ aState[ 1 ] ] == ")" )
         AAdd( aArgs, EvalExpr( aToks, aState, aEnv ) )
      ENDDO
      IF aState[ 1 ] > nLen .OR. ! ( aToks[ aState[ 1 ] ] == ")" )
         BREAK( "syntax_error" )
      ENDIF
      aState[ 1 ] += 1

      IF cHead == "neg"
         IF Len( aArgs ) != 1
            BREAK( "arity_mismatch" )
         ENDIF
         RETURN -aArgs[ 1 ]
      ENDIF
      IF Len( aArgs ) != 2
         BREAK( "arity_mismatch" )
      ENDIF
      IF cHead == "+"
         nOut := aArgs[ 1 ] + aArgs[ 2 ]
      ELSEIF cHead == "-"
         nOut := aArgs[ 1 ] - aArgs[ 2 ]
      ELSEIF cHead == "*"
         nOut := aArgs[ 1 ] * aArgs[ 2 ]
      ELSE
         IF aArgs[ 2 ] == 0
            BREAK( "division_by_zero" )
         ENDIF
         nOut := aArgs[ 1 ] / aArgs[ 2 ]
      ENDIF
      IF ( nOut - nOut ) != 0
         BREAK( "division_by_zero" )
      ENDIF
      RETURN nOut
   ENDIF

   BREAK( "syntax_error" )
   RETURN 0

FUNCTION EvaluateLines( cContent )
   LOCAL aOut := {}
   LOCAL nLen := Len( cContent )
   LOCAL nPos := 1
   LOCAL nNl, cRaw, cLine, aToks, aState, nVal, cErr

   DO WHILE nPos <= nLen
      nNl := At( Chr( 10 ), SubStr( cContent, nPos ) )
      IF nNl == 0
         cRaw := SubStr( cContent, nPos )
         nPos := nLen + 1
      ELSE
         cRaw := SubStr( cContent, nPos, nNl - 1 )
         nPos += nNl
      ENDIF
      cLine := AllTrim( StrTran( StrTran( cRaw, Chr( 13 ), "" ), Chr( 9 ), " " ) )
      IF ! Empty( cLine ) .AND. ! ( Left( cLine, 1 ) == "#" )
         aToks := Tokenize( cLine )
         aState := { 1 }
         cErr := ""
         nVal := 0
         BEGIN SEQUENCE
            nVal := EvalExpr( aToks, aState, {} )
            IF aState[ 1 ] <= Len( aToks )
               BREAK( "syntax_error" )
            ENDIF
         RECOVER USING cErr
         END SEQUENCE
         IF ! Empty( cErr )
            AAdd( aOut, "error " + cErr )
         ELSE
            AAdd( aOut, "ok " + FormatFixed6( nVal ) )
         ENDIF
      ENDIF
   ENDDO
   RETURN aOut
