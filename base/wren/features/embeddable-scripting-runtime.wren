// Host C embedding via <wren.h>:
// WrenConfiguration config; wrenInitConfiguration(&config);
// WrenVM* vm = wrenNewVM(&config);
// wrenInterpret(vm, "main", "var result = 6 * 7");
// wrenFreeVM(vm);

class HostScript {
  static evaluate() {
    return 6 * 7
  }
}

System.print(HostScript.evaluate())
