(module
  ;; Minimal module exported to the WebAssembly bytecode target.
  (func $add (export "add") (param $left i32) (param $right i32) (result i32)
    (i32.add (local.get $left) (local.get $right)))

  (func (export "example") (result i32)
    (call $add (i32.const 20) (i32.const 22)))
)
