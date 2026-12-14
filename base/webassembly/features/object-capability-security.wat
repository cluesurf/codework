(module
  ;; Zero ambient authority: the module can only invoke explicitly imported capabilities.
  (import "capability" "readByte" (func $readByte (param externref) (result i32)))

  (func (export "countLines") (param $reader externref) (result i32)
    (local $byte i32)
    (local $lines i32)
    (block $eof
      (loop $next
        (local.set $byte (call $readByte (local.get $reader)))
        (br_if $eof (i32.lt_s (local.get $byte) (i32.const 0)))
        (if (i32.eq (local.get $byte) (i32.const 10)) ;; newline byte
          (then (local.set $lines (i32.add (local.get $lines) (i32.const 1)))))
        (br $next)))
    (local.get $lines))
)
