(module
  (memory $codeData 1)
  (memory $scratchData 1)

  (func (export "readIsolatedMemories") (result i32 i32)
    (i32.store8 $codeData    (i32.const 0) (i32.const 0x11))
    (i32.store8 $scratchData (i32.const 0) (i32.const 0x22))
    (i32.load8_u $codeData    (i32.const 0)) ;; 0x11
    (i32.load8_u $scratchData (i32.const 0))) ;; 0x22
)
