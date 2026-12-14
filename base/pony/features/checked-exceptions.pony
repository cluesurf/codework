primitive PortReader
  // Marking a function partial with `?` forces every caller to catch or propagate error.
  fun read_port(text: String): U16 ? =>
    text.u16()?

actor Main
  new create(env: Env) =>
    for raw in ["8080"; "bad"].values() do
      try
        let port = PortReader.read_port(raw)?
        env.out.print(port.string())
      else
        env.out.print("PortFormatError: " + raw)
      end
    end
