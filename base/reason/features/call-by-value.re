let addTenLocally = amount => {
  let local = ref(amount);
  local := local^ + 10;
  local^;
};

let () = {
  let price = 50;
  let updated = addTenLocally(price);
  assert(updated == 60 && price == 50);
  assert(addTenLocally(0) == 10);
  Printf.printf("updated=%d price=%d\n", updated, price);
};
