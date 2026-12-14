let ports : { _ : Number } = {
  http = 80,
  https = 443,
  ssh = 22,
}
in
{
  https = std.record.get "https" ports,
  ssh = std.record.get "ssh" ports,
}
