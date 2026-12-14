def lookup-port [service: string]: nothing -> int {
  let ports = {
    http: 80
    https: 443
    ssh: 22
  }
  $ports | get $service
}

print (lookup-port "https")
print (lookup-port "ssh")
