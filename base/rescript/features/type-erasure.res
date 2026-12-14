type box<'a> = {value: 'a}

@val @scope("Object") external getPrototypeOf: 'a => unknown = "getPrototypeOf"
@get external getConstructor: 'a => unknown = "constructor"

let sameRuntimeBox = (): bool => {
  let intBox: box<int> = {value: 1}
  let stringBox: box<string> = {value: "a"}
  getPrototypeOf(intBox) === getPrototypeOf(stringBox) &&
    getConstructor(intBox) === getConstructor(stringBox)
}

assert(sameRuntimeBox() == true)
Console.log(sameRuntimeBox())
