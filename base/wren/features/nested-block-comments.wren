class Demo {
  static activeValue() {
    /*
      var disabled = /* nested disabled expression: 10 + 20 */ 99
      return disabled
    */
    return 42
  }
}

System.print(Demo.activeValue())
