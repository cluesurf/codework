(module
  ;; WIT interface greeter:
  ;;   record person { name: string, age: u32 }
  ;;   greet: func(p: person) -> string
  (memory (export "memory") 1)
  (data (i32.const 0) "Hello, ")
  (data (i32.const 16) "Ada")
  (global $bump (mut i32) (i32.const 64))

  (func (export "cabi_realloc") (param i32 i32 i32 i32) (result i32)
    (local $pointer i32)
    (local.set $pointer (global.get $bump))
    (global.set $bump (i32.add (local.get $pointer) (local.get 3)))
    (local.get $pointer))

  ;; Canonical ABI lowering: person { name: (ptr, len), age: u32 } -> retptr (ptr, len)
  (func (export "greeter#greet")
    (param $name_pointer i32) (param $name_length i32) (param $age i32) (result i32)
    (local $output i32)
    (local.set $output (i32.const 128))
    (memory.copy (local.get $output) (i32.const 0) (i32.const 7)) ;; "Hello, "
    (memory.copy (i32.add (local.get $output) (i32.const 7)) (local.get $name_pointer) (local.get $name_length))
    (i32.store8 (i32.add (local.get $output) (i32.add (i32.const 7) (local.get $name_length))) (i32.const 32))
    (i32.store8 (i32.add (local.get $output) (i32.add (i32.const 8) (local.get $name_length))) (i32.const 40))
    (i32.store8 (i32.add (local.get $output) (i32.add (i32.const 9) (local.get $name_length)))
      (i32.add (i32.const 48) (i32.div_u (local.get $age) (i32.const 10))))
    (i32.store8 (i32.add (local.get $output) (i32.add (i32.const 10) (local.get $name_length)))
      (i32.add (i32.const 48) (i32.rem_u (local.get $age) (i32.const 10))))
    (i32.store8 (i32.add (local.get $output) (i32.add (i32.const 11) (local.get $name_length))) (i32.const 41))
    (i32.store (i32.const 32) (local.get $output))
    (i32.store (i32.const 36) (i32.add (local.get $name_length) (i32.const 12)))
    (i32.const 32))
)
