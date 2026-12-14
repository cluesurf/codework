# Blade

Blade is Laravel's compiled PHP template engine. Blade directives (`@foreach`, `@forelse`, `@empty`, `@class`) and escaped output expressions (`{{ ... }}`) compile into cached plain PHP files executed with minimal runtime overhead.

## Implementation notes

- `01-structured-document` uses `{{ ... }}` auto-escaped PHP output for `<`, `>`, and `&`, `@foreach` over benchmark rows with right-aligned `number_format` numeric columns, and `<pre><code>` plus `<math>` blocks.
- `02-component-or-theme` uses Blade's `@forelse ($runs as $run) ... @empty ... @endforelse` directive to handle populated and empty states in a single block alongside `@class` conditional badge classes and `data-theme`.
- `test.php` compiles each `.blade.php` file through `\Illuminate\View\Compilers\BladeCompiler` into `{buildDirectory}`, evaluates it against empty and populated fixtures, and checks HTML escaping and state output.

## Trade-offs

- Compiling directly into cached PHP scripts avoids a template interpreter loop at request time while providing ergonomic directives like `@forelse` and `@class`.
- Full PHP expressions remain valid inside directives, so Blade is designed for trusted application views rather than untrusted user templates.
