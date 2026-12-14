# Dylan Errors

Failure representation propagation cleanup and recovery protocols.

## Nonunwinding condition handlers

- Feature slug: `nonunwinding-condition-handlers`
- Support: built in

Inspect a signaled condition while recovery points remain active.

## Restarts

- Feature slug: `restarts`
- Support: built in
- Reference: https://www.lispworks.com/documentation/HyperSpec/Body/09_adb.htm

Advertise named recovery actions separately from condition handlers.

## Exceptions

- Feature slug: `exceptions`
- Support: built in

Transfer a failure to a dynamically enclosing handler.

## Finally blocks

- Feature slug: `finally-blocks`
- Support: built in

Run cleanup on normal and exceptional exits.
