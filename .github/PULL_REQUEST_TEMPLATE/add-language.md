<!--
Use this template when adding a new language directory under base/<slug>/.
Read CONTRIBUTING.md for the full manifest schema, code/test split rules, and review process.
-->

## Add language

### Checklist

- [ ] Added one directory at `base/<slug>/` using a lowercase kebab-case slug with no spaces
- [ ] Added `base/<slug>/language.json` matching `LanguageManifest` in `task/run.ts`, using unabbreviated placeholders (`{benchmarkDirectory}`, `{buildDirectory}`, `{rootDirectory}`)
- [ ] Added a concise, neutral `base/<slug>/readme.md` with zero marketing slogans, star counts, or self-reported benchmark timings
- [ ] Separated pure algorithm code (`code.<ext>`) from CLI harness code (`test.<ext>`) for each implemented benchmark under `base/<slug>/benchmarks/<id>/`
- [ ] Declared `category` (`standard`, `idiomatic`, or `optimized`) and orthogonal `tags` accurately
- [ ] Verified locally with `npm test` and `node task/run.ts --language <slug>` (every implemented benchmark reports `PASS`)
- [ ] Confirmed zero external network calls (other than the controlled local HTTP server in `07-concurrent-tasks`), zero hardcoded outputs, and zero committed `tmp/` reports or local machine paths
- [ ] Confirmed contributed code and docs are original or properly attributed and licensed under Apache-2.0

### Language summary

| Field | Value |
| --- | --- |
| Name | |
| Slug | |
| Homepage or spec URL | |
| Compiler or runtime repository | |
| Category | `standard` / `idiomatic` / `optimized` |
| Tags | |
| Toolchain version tested | |

### Toolchain setup and notes

How should a reviewer install the toolchain to verify this PR locally? Note any benchmarks left unimplemented (or `not_applicable` for non-general-purpose languages) and any `unsafe`, FFI, or external dependency usage.

### Local verification output

Paste the output of `node task/run.ts --language <slug>` below (or note if this is a profile/docs-only language entry without executable benchmarks).

```text
```

### Affiliation

Optional: let reviewers know if you maintain or contribute to this language. Maintainer submissions are welcome and go through the same verification gates as every other entry.
