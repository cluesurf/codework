# Gojo Errors

Failure representation propagation cleanup and recovery protocols.

## Error only defer

- Feature slug: `error-only-defer`
- Support: built in
- Reference: https://ziglang.org/documentation/master/index.html

Schedule cleanup only when returning an error.

## Error unions

- Feature slug: `error-unions`
- Support: built in
- Reference: https://github.com/egoist/gojo#readme

Pair a payload type with a set of possible errors.

## Error values

- Feature slug: `error-values`
- Support: built in
- Reference: https://github.com/egoist/gojo#readme

Propagate failures through ordinary formula values.

## Typed error propagation

- Feature slug: `error-propagation`
- Support: built in
- Reference: https://github.com/egoist/gojo#readme

Track recoverable failure types explicitly across function call boundaries.
