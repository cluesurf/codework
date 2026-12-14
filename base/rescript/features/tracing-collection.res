type rec node = {
  value: string,
  mutable next: option<node>,
}

type weakRef<'a>
@new external makeWeakRef: 'a => weakRef<'a> = "WeakRef"
@send external deref: weakRef<'a> => option<'a> = "deref"
@val external collectGarbage: option<unit => unit> = "gc"

let runCollectionDemo = (): (string, bool) => {
  let tail = {value: "tail", next: None}
  let head = {value: "head", next: Some({value: "middle", next: Some(tail)})}
  let weakOrphan = {
    let orphanA = {value: "a", next: None}
    let orphanB = {value: "b", next: Some(orphanA)}
    orphanA.next = Some(orphanB)
    makeWeakRef(orphanA)
  }
  collectGarbage->Option.forEach(gc => gc())
  let tailValue = switch head.next {
  | Some({next: Some(last)}) => last.value
  | _ => ""
  }
  (tailValue, deref(weakOrphan)->Option.isSome)
}

Console.log(runCollectionDemo())
