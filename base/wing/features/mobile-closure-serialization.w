bring cloud;

let multiplier = 3;

let worker = new cloud.Function(inflight (payload: str?): str? => {
  let x = num.fromStr(payload ?? "0");
  return "{x * multiplier}";
});

test "serialized closure evaluates remotely" {
  let result = worker.invoke("14");
  assert(result == "42");
}
