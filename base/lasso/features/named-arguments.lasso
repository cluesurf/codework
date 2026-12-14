<?lasso
define connect(-host::string, -port::integer, -tls::boolean)::string => {
  local(scheme = #tls ? 'https' | 'http')
  return #scheme + '://' + #host + ':' + #port
}

stdoutnl(connect(-tls = true, -port = 443, -host = 'example.com'))
?>
