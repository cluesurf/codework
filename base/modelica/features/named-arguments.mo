package ConnectionDemo
  function connectEndpoint
    input String host;
    input Integer port;
    input Boolean tls;
    output String url;
  protected
    String scheme = if tls then "https" else "http";
  algorithm
    url := scheme + "://" + host + ":" + String(port);
  end connectEndpoint;

  // Reordered named arguments bind by parameter name
  constant String endpoint = connectEndpoint(tls = true, port = 443, host = "example.com");
end ConnectionDemo;
