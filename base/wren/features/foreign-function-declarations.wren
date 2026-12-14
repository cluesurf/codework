// Host C binds LibC.abs(_) to libc abs(int) via foreignMethodFn
foreign class LibC {
  foreign static abs(value)
}

System.print(LibC.abs(-42))
System.print(LibC.abs(17))
