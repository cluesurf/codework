[ServerOptions UNIT Basic
  <host (a String (DEFAULT "localhost"))>
  <port (a Integer (DEFAULT 8080))>
  <tls (a Boolean (DEFAULT NIL))>]

[ApiServer UNIT Individual
  <SELF (a ServerOptions with
    port = 9000)>]

(LIST (GETVALUE 'ApiServer 'host)
      (GETVALUE 'ApiServer 'port)
      (GETVALUE 'ApiServer 'tls)) ; => ("localhost" 9000 NIL)
