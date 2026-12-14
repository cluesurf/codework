let connect = (~host, ~port, ~tls) => {
  let scheme = tls ? "https" : "http";
  Printf.sprintf("%s://%s:%d", scheme, host, port);
};

let () = {
  let url = connect(~tls=true, ~port=443, ~host="example.com");
  assert(url == "https://example.com:443");
  print_endline(url);
};
