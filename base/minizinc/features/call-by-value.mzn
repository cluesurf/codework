% Parameter arguments are evaluated and passed by value without mutating callers.
function int: add_ten_locally(int: amount) =
  let {
    int: updated = amount + 10;
  } in updated;

int: price = 50;
int: raised = add_ten_locally(price);
int: from_zero = add_ten_locally(0);

constraint assert(raised == 60 /\ price == 50, "caller price must remain 50");
constraint assert(from_zero == 10, "expected 10 from 0");

solve satisfy;
output [
  "raised = ", show(raised), ", caller price = ", show(price), "\n"
];
