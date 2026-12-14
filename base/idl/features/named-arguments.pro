FUNCTION connect, HOST=host, PORT=port, TLS=tls
  COMPILE_OPT idl2
  scheme = tls ? 'https' : 'http'
  RETURN, `${scheme}://${host}:${port}`
END

url = connect(TLS=1B, PORT=443, HOST='example.com')
PRINT, url
END
