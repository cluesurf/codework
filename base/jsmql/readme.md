# JSMQL

JSMQL is a strict JavaScript-subset query language by Vasyl Boroviak that compiles expressions, arrow functions, and template literals directly to native MongoDB MQL JSON filters, aggregation pipelines, and updates.

## Implementation notes

- Upstream public repository: [flash-oss/jsmql](https://github.com/flash-oss/jsmql) and playground [jsmql.js.org/playground.html](https://jsmql.js.org/playground.html).
- Published on npm as `@koresar/jsmql` with ESM/CJS builds, ambient TypeScript globals, BSON constructors, and a `jsmql` CLI.

## Trade-offs

- Replaces deprecated MongoDB server-side JavaScript with index-friendly MQL JSON that developers can lint, format, and test like ordinary JS.
- Scoped strictly to MongoDB query and aggregation compilation rather than general-purpose scripting.
