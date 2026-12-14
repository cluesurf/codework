-- LiveCode Builder FFI binding to libc abs(int)
module org.example.clib
   use com.livecode.foreign

   foreign handler C_Abs(in pValue as CInt) returns CInt binds to "c:abs"

   public handler RunAbsChecks() returns List
      return [C_Abs(-42), C_Abs(17)] -- [42, 17]
   end handler
end module
