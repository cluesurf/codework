; @key parameters bound by explicit ?name keywords in any order
procedure(connect(@key host port tls)
  sprintf(nil "%s://%s:%d" if(tls "https" "http") host port)
)

printf("%s\n" connect(?tls t ?port 443 ?host "example.com"))
