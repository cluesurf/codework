(module
  (func (export "activeValue") (result i32)
    (;
      Outer block comment wrapping a disabled expression:
      (; (i32.add (i32.const 10) (i32.const 5)) ;)
      Inner closing delimiter does not end this outer comment.
    ;)
    (i32.const 42)
  )
)
