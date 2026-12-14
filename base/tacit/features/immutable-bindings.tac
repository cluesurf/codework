unit Constants {
  export public port : Int = 8080;
  export public next_port : Int = @add port 1;

  -- Reassigning `port = 9090` is rejected statically by Tacit.
  export public ports : (Int, Int) = (port, next_port);
}
