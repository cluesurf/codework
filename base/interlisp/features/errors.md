# Interlisp Errors

Failure representation propagation cleanup and recovery protocols.

## Restarts

- Feature slug: `restarts`
- Support: built in
- Reference: https://www.lispworks.com/documentation/HyperSpec/Body/09_adb.htm

Advertise named recovery actions separately from condition handlers.

## Exceptions

- Feature slug: `exceptions`
- Support: built in

Transfer a failure to a dynamically enclosing handler.
