ServerOptions <: object(
  host:string = "localhost",
  port:integer = 8080,
  tls:boolean = false)

[main() : void ->
  let opts := ServerOptions(port = 9000) in
    printf("~A:~A tls=~A\n", opts.host, opts.port, opts.tls)]
