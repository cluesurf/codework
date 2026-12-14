type endpoint = {
  host: string,
  port: int,
};

let () = {
  let host = "api.local";
  let port = 443;
  let service = {host, port};
  let {host, port} = service;
  assert(host == "api.local" && port == 443);
  Printf.printf("%s:%d\n", host, port);
};
