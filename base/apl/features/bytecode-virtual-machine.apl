⍝ Dyalog APL compiles functions to managed workspace bytecode executed on the VM.
Hello ← {
  ⎕ ← 'Hello, Ada!'
}

Hello 0   ⍝ executes on the APL VM and prints 'Hello, Ada!'
