// Module Prelude re-exports symbols from MathInternal:
//   @_exported import func MathInternal.clamp
enum MathInternal {
    static func clamp(_ x: Int, _ lo: Int, _ hi: Int) -> Int {
        min(max(x, lo), hi)
    }
}

enum Prelude {
    static func clamp(_ x: Int, _ lo: Int, _ hi: Int) -> Int {
        MathInternal.clamp(x, lo, hi)
    }
}

print(Prelude.clamp(15, 0, 10))
print(Prelude.clamp(-2, 0, 10))
