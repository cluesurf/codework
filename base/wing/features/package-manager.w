// Package manifest package.json: {"name": "hello-demo", "main": "main.w"}
// Build with: wing compile main.w
bring cloud;

let appBucket = new cloud.Bucket();
appBucket.addObject("package.txt", "hello-demo");

test "hello-demo package builds and runs" {
  assert(appBucket.get("package.txt") == "hello-demo");
}
