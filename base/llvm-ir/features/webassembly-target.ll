; Compile to WebAssembly: llc -mtriple=wasm32-unknown-unknown -filetype=obj add.ll
target triple = "wasm32-unknown-unknown"

define i32 @add(i32 %a, i32 %b) #0 {
entry:
  %sum = add i32 %a, %b
  ret i32 %sum
}

attributes #0 = { "wasm-export-name"="add" }
