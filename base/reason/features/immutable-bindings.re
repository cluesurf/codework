let () = {
  let port = 8080;
  let nextPort = port + 1;
  /* Reassigning `port = 9090` is rejected at compile time because bindings are immutable. */
  assert(nextPort == 8081);
  Printf.printf("port=%d nextPort=%d\n", port, nextPort);
};
