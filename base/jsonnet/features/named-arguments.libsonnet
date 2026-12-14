local connect(host, port, tls) =
  (if tls then 'https' else 'http') + '://' + host + ':' + std.toString(port);

{
  connect:: connect,
  endpoint: connect(tls=true, port=443, host='example.com'),
}
