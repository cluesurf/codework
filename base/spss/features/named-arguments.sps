DEFINE !connect (host=!TOKENS(1) /port=!TOKENS(1) /tls=!TOKENS(1)).
  INPUT PROGRAM.
    STRING url (A64).
    !IF (!tls = 1) !THEN
      COMPUTE url = CONCAT('https://', !host, ':', LTRIM(STRING(!port, F5.0))).
    !ELSE
      COMPUTE url = CONCAT('http://', !host, ':', LTRIM(STRING(!port, F5.0))).
    !IFEND
    END CASE.
    END FILE.
  END INPUT PROGRAM.
!ENDDEFINE.
!connect tls=1 port=443 host='example.com'.
LIST VARIABLES=url.
EXECUTE.
