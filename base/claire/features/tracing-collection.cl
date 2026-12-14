Node <: object(label:string, next:any = unknown)

[gcDemo() : string ->
  let tail := Node(label = "tail"),
      middle := Node(label = "middle", next = tail),
      head := Node(label = "head", next = middle) in
    (let a := Node(label = "orphanA"),
         b := Node(label = "orphanB", next = a) in
       a.next := b,
     gc(),
     (head.next as Node).label)]
