module Auth: {
  type token;
  let issueToken: string => token;
  let tokenPrefix: token => string;
} = {
  type token = string;
  let issueToken = raw => raw;
  let tokenPrefix = token => String.sub(token, 0, min(3, String.length(token)));
};

/* Outside Auth, `Auth.tokenPrefix("abc123")` fails to compile because `Auth.token` is opaque. */
let () = {
  let issued = Auth.issueToken("abc123");
  assert(Auth.tokenPrefix(issued) == "abc");
  print_endline(Auth.tokenPrefix(issued));
};
