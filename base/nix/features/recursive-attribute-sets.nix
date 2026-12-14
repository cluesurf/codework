let
  pkg = rec {
    name = "app";
    version = "2.0";
    tag = name + "-" + version;
  };
in
assert pkg.tag == "app-2.0";
pkg
