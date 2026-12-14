bring cloud;

let configBucket = new cloud.Bucket();
configBucket.addObject("config.json", Json.stringify({ mode: "safe" }));

// Wing grants only least-privilege bucket.get to this inflight function;
// ungranted cloud or network operations are denied at the sandbox boundary.
let reader = new cloud.Function(inflight (): str => {
  return configBucket.get("config.json");
});

test "sandboxed worker reads allowed config only" {
  let data = reader.invoke("") ?? "";
  assert(data.contains("safe"));
}
