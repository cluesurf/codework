def connect [
  --host: string
  --port: int
  --tls
]: nothing -> string {
  let scheme = if $tls { "https" } else { "http" }
  $"($scheme)://($host):($port)"
}

print (connect --tls --port 443 --host "example.com")
