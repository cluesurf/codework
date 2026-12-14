func httpLabel(code : Nat) : Text {
  switch (code) {
    case (200) { "ok" };
    case (404) { "not_found" };
    case (500) { "server_error" };
    case (_) { "other" };
  }
};

assert (httpLabel(200) == "ok");
assert (httpLabel(404) == "not_found");
assert (httpLabel(418) == "other");
