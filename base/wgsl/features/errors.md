# WGSL Errors

Failure representation propagation cleanup and recovery protocols.

## Must use return checks

- Feature slug: `must-use-return-checks`
- Support: built in

Warn or fail when a caller silently ignores a returned error or critical value.
