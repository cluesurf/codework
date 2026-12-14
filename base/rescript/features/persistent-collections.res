let rec append = (items: list<'a>, element: 'a): list<'a> =>
  switch items {
  | list{} => list{element}
  | list{head, ...tail} => list{head, ...append(tail, element)}
  }

let deriveVersion = (base: list<int>, element: int): (list<int>, list<int>) => {
  let next = append(base, element)
  (base, next)
}

let (original, updated) = deriveVersion(list{1, 2, 3}, 4)
assert(original == list{1, 2, 3})
assert(updated == list{1, 2, 3, 4})
Console.log((original, updated))
