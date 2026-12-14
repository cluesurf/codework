void OnStart() {
   char small = 127;
   ushort port = 65535;
   long counter = 1000000000000;
   Print("Int8=", sizeof(small), " UInt16=", sizeof(port), " Int64=", sizeof(counter));
}
