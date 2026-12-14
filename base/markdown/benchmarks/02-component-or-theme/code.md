# Benchmark Status Component and Theme Tokens

## Responsive Light and Dark Tokens

| Token | Light | Dark | Breakpoint Note |
| :--- | :--- | :--- | :--- |
| `--surface-background` | `#ffffff` | `#09090b` | All viewports |
| `--surface-subtle` | `#f4f4f5` | `#18181b` | All viewports |
| `--ink-primary` | `#18181b` | `#fafafa` | Contrast >= 4.5:1 |
| `--badge-pass` | `#065f46` | `#a7f3d0` | Populated pass state |
| `--badge-fail` | `#9f1239` | `#fecdd3` | Populated fail state |
| `--panel-padding` | `1rem` | `1.5rem` | Expands at `48rem` |

## Populated State

- **Rust** (`3,369 us`) [`pass`][status-pass]
- **Go** (`7,840 us`) [`pass`][status-pass]
- **Python** (`84,210 us`) [`fail`][status-fail]

## Empty State

> No benchmark runs recorded. Status: [`empty`][status-empty]

[status-pass]: #status-pass "Verified passing benchmark run"
[status-fail]: #status-fail "Failed benchmark run"
[status-empty]: #status-empty "No benchmark runs recorded"
