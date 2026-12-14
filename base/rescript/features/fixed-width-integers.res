type typedArray<'a>
@new external makeInt8Array: array<int> => typedArray<int> = "Int8Array"
@new external makeUint16Array: array<int> => typedArray<int> = "Uint16Array"
@new external makeBigInt64Array: array<bigint> => typedArray<bigint> = "BigInt64Array"
@get external bytesPerElement: typedArray<'a> => int = "BYTES_PER_ELEMENT"
@get_index external getAt: (typedArray<'a>, int) => 'a = ""

let small = makeInt8Array([127])
let port = makeUint16Array([65535])
let counter = makeBigInt64Array([1_000_000_000_000n])

assert(bytesPerElement(small) == 1 && getAt(small, 0) == 127)
assert(bytesPerElement(port) == 2 && getAt(port, 0) == 65535)
assert(bytesPerElement(counter) == 8 && getAt(counter, 0) == 1_000_000_000_000n)
Console.log((bytesPerElement(small), bytesPerElement(port), bytesPerElement(counter)))
