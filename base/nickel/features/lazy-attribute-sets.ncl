let configuration = {
  ok = 42,
  unused = std.fail_with "boom",
}
in
{
  selected = configuration.ok,
}
