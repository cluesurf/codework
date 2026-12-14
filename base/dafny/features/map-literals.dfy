function LookupPort(service: string): int
{
  var ports: map<string, int> := map["http" := 80, "https" := 443, "ssh" := 22];
  if service in ports then ports[service] else -1
}

method Main() {
  assert LookupPort("https") == 443;
  assert LookupPort("ssh") == 22;
  print LookupPort("https"), ", ", LookupPort("ssh"), "\n";
}
