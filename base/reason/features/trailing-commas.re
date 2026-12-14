let colors = [|
  "red",
  "green",
  "blue",
|];

let joinTwo = (
  first,
  second,
) => first ++ "-" ++ second;

let () = {
  let combined = joinTwo(
    "red",
    "blue",
  );
  assert(Array.length(colors) == 3);
  assert(combined == "red-blue");
  Printf.printf("%d, %s\n", Array.length(colors), combined);
};
