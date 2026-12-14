use "pony_test"

primitive Math
  fun add(a: I64, b: I64): I64 =>
    a + b

actor Main is TestList
  new create(env: Env) =>
    PonyTest(env, this)

  new make() =>
    None

  fun tag tests(test: PonyTest) =>
    test(_TestAdd)

class iso _TestAdd is UnitTest
  fun name(): String =>
    "adds integers"

  fun apply(h: TestHelper) =>
    h.assert_eq[I64](5, Math.add(2, 3))
