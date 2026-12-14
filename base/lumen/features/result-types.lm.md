cell parsePort(text: String) -> result[Int, String]
  match parse_int(text)
    ok(port) ->
      if port >= 1 and port <= 65535
        return ok(port)
      end
      return err("port out of range")
    err(_) -> return err("invalid integer")
  end
end
