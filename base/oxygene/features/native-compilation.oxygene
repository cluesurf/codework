namespace HelloNative;

// Compiled via Elements Island LLVM backend to a standalone native binary.
type
  Program = class
  public
    class method Main(args: array of String): Int32;
    begin
      writeLn('Hello, Ada!');
    end;
  end;

end.
