record ServerOptions,
  host : String = "localhost",
  port : Int32 = 8080,
  tls : Bool = false

options = ServerOptions.new(port: 9000)
puts "#{options.host}:#{options.port} tls=#{options.tls}"
