let package = {
  name = "app",
  version = "2.0",
  tag = "%{name}-%{version}",
}
in
{
  tag = package.tag,
}
