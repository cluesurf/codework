unit Ping {
  export public record_ping : Unit -> Unit ! IO =
    lambda _.
      let _ = @print "ping\n" in
      ();

  export public verify_unit : Unit -> Bool ! IO =
    lambda _.
      let done : Unit = record_ping () in
      @eq done ();
}
