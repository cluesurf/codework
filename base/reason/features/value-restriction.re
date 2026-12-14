let emptyList = [];

let usePureEmpty = () => ([1, ...emptyList], ["a", ...emptyList]);

/* Mutable reference gets a weak type variable locked on first concrete use. */
let box = ref([]);

let () = {
  let (ints, strings) = usePureEmpty();
  box := [1];
  assert(List.hd(ints) == 1 && List.hd(strings) == "a");
  assert(List.length(box^) == 1);
  Printf.printf("%d %s %d\n", List.hd(ints), List.hd(strings), List.length(box^));
};
