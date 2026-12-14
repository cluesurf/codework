# Edinburgh IMP Errors

Failure representation propagation cleanup and recovery protocols.

## Error stack trace capture

- Feature slug: `error-stack-trace-capture`
- Support: built in

Record lightweight error return traces along propagation paths without unwinding overhead.

## Exceptions

- Feature slug: `exceptions`
- Support: built in

Transfer a failure to a dynamically enclosing handler.
