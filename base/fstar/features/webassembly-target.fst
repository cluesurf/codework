module WasmAdd

module U32 = FStar.UInt32

// Extract directly to WebAssembly with KaRaMeL:
// krml -wasm WasmAdd.fst
let add (a b : U32.t) : U32.t =
  U32.add_mod a b

let verify_add () : Lemma (U32.v (add 20ul 22ul) == 42) = ()
