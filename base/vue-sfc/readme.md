# Vue SFC

Vue Single-File Components (`.vue`) co-locate `<script setup>`, `<template>`, and `<style scoped>` blocks in one file compiled by `@vue/compiler-sfc`. Templates compile to optimized render functions with static hoisting, automatic HTML escaping, and scoped CSS selectors.

## Implementation notes

- `01-structured-document` pairs `<script setup lang="ts">` props with a `<template>` rendering right-aligned `tabular-nums` columns via `v-for`, auto-escaped text interpolations for `<`, `>`, and `&`, and `<pre><code>` plus `<math>` blocks with `<style scoped>`.
- `02-component-or-theme` uses `v-if="runs.length === 0"` and `v-else` for empty versus populated states with status badge bindings and scoped light and dark CSS custom properties without duplicating markup.
- `test.mjs` invokes `@vue/compiler-sfc` (`parse`, `compileScript`, `compileTemplate`, and `compileStyle`) on each `.vue` file and checks for zero parse or compiler errors.

## Trade-offs

- Separating template, script, and scoped CSS within one file preserves HTML readability while enabling static template optimizations.
- Single-file components require Vue's compiler and build plugin, and splitting several small helper components inside one `.vue` file is less ergonomic than JSX.
