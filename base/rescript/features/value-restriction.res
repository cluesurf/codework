let emptyList: list<'a> = list{}

let usePureEmpty = (): (list<int>, list<string>) => {
  let ints = list{1, ...emptyList}
  let words = list{"a", ...emptyList}
  (ints, words)
}

// Value restriction: mutable references cannot stay polymorphic across types.
let box = ref(list{})
box := list{1}
// `box := list{"a"}` fails at compile time because `box` is fixed to `ref<list<int>>`.

let pair = usePureEmpty()
assert(pair == (list{1}, list{"a"}))
Console.log(pair)
