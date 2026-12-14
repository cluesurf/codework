class Test {
  /*@ ensures \result == true; @*/
  static boolean verifyProtocol() {
    Code proto = new Code();
    //@ assert proto.isSafe();
    proto.request1();
    //@ assert proto.isSafe();
    proto.request2();
    //@ assert proto.isSafe();
    proto.enter2();
    //@ assert proto.isSafe();
    proto.exit2();
    //@ assert proto.isSafe();
    proto.enter1();
    //@ assert proto.isSafe();
    proto.exit1();
    //@ assert proto.isSafe();
    return proto.isSafe();
  }

  public static void main(String[] arguments) {
    //@ assert verifyProtocol();
  }
}
