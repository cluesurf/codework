(module
  ;; Shared Wasm runtime interop with a sibling-language list module via externref.
  (import "sibling:collections" "newList"  (func $newList (result externref)))
  (import "sibling:collections" "addItem"  (func $addItem (param externref i32 i32)))
  (import "sibling:collections" "listSize" (func $listSize (param externref) (result i32)))

  (memory (export "memory") 1)
  (data (i32.const 0) "alpha")
  (data (i32.const 8) "beta")

  (func (export "demoSharedList") (result i32)
    (local $list externref)
    (local.set $list (call $newList))
    (call $addItem (local.get $list) (i32.const 0) (i32.const 5))
    (call $addItem (local.get $list) (i32.const 8) (i32.const 4))
    (call $listSize (local.get $list))) ;; 2
)
