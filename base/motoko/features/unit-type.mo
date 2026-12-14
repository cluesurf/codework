func recordPing() : () {
  ()
};

func verifyUnit() : Bool {
  let done : () = recordPing();
  done == ()
};

assert (verifyUnit());
