#!/usr/bin/env nu

# Running `./hello-script.nu` dispatches through `/usr/bin/env nu`
# while Nushell ignores the leading `#!` line and runs the body.
let status = "ok"
print $status
