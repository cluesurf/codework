function NatToString(n: nat): string
  decreases n
{
  var digits := "0123456789";
  if n < 10 then [digits[n]]
  else NatToString(n / 10) + [digits[n % 10]]
}

function Connect(host: string, port: nat, tls: bool): string
{
  (if tls then "https://" else "http://") + host + ":" + NatToString(port)
}

method Main() {
  var url := Connect(tls := true, port := 443, host := "example.com");
  assert url == "https://example.com:443";
  print url, "\n";
}
