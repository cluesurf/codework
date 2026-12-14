type node = {
  value: string,
  mutable next: option(node),
};

let () = {
  let tail = {value: "tail", next: None};
  let head = {value: "head", next: Some({value: "middle", next: Some(tail)})};
  let weakRef = Weak.create(1);
  let () = {
    let orphanA = {value: "a", next: None};
    let orphanB = {value: "b", next: Some(orphanA)};
    orphanA.next = Some(orphanB);
    Weak.set(weakRef, 0, Some(orphanA));
  };
  Gc.full_major();
  let tailLabel =
    switch (head.next) {
    | Some({next: Some(last)}) => last.value
    | _ => ""
    };
  assert(tailLabel == "tail");
  Printf.printf("tail=%s orphan_alive=%b\n", tailLabel, Weak.check(weakRef, 0));
};
