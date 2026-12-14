# Rustus

Rustus is a Rust frontend for Scalus by Lantr that compiles annotated Rust validator functions into Cardano Plutus V3 UPLC scripts while keeping validators runnable directly under `cargo test`.

## Implementation notes

- Upstream public repository: [lantr-io/rustus](https://github.com/lantr-io/rustus).
- Procedural macros (`#[rustus::compile]`, `ToData`, `FromData`) emit Scalus SIR JSON that an embedded JVM Scalus loader lowers to flat UPLC and evaluates in the Plutus CEK machine.
- Licensed under Apache-2.0.

## Trade-offs

- Lets Cardano developers write and unit-test smart contracts using familiar Rust tooling and Cargo.
- Currently requires a JDK and sbt alongside Rust and accepts only a small v0.1.0 subset of Rust.
