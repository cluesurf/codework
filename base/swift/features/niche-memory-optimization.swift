let pointerSize = MemoryLayout<UnsafeRawPointer>.size
let optionalPointerSize = MemoryLayout<UnsafeRawPointer?>.size
let boolSize = MemoryLayout<Bool>.size
let optionalBoolSize = MemoryLayout<Bool?>.size

print(pointerSize, optionalPointerSize)
print(boolSize, optionalBoolSize)
