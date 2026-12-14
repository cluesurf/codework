let
  config = {
    ok = 42;
    unused = builtins.abort "boom";
  };
in
assert config.ok == 42;
{
  value = config.ok;
}
