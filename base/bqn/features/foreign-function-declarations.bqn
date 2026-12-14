# Bind C standard library abs(int32_t) -> int32_t via CBQN •FFI
# Passing "" resolves symbols from the current process (libc); uppercase invokes it
cabs ← "" •FFI "i32"‿"abs"‿">i32"

fromNeg ← Cabs ¯42   # 42
fromPos ← Cabs 17    # 17
⟨fromNeg, fromPos⟩
