% S-Lang passes named arguments as semicolon-delimited qualifiers in any order
define connect()
{
   variable host = qualifier("host", "localhost");
   variable port = qualifier("port", 80);
   variable tls = qualifier("tls", 0);
   variable scheme = tls ? "https" : "http";
   return sprintf("%s://%s:%d", scheme, host, port);
}

variable url = connect(; tls = 1, port = 443, host = "example.com");
vmessage("url = %s", url);
