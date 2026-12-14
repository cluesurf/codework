# XAML

XAML (Extensible Application Markup Language) is a declarative XML-based UI markup language used by WPF, WinUI, .NET MAUI, and Avalonia to instantiate object graphs, data bindings, resource dictionaries, and style triggers.

## Implementation notes

- `01-structured-document` defines a `UserControl` benchmark summary card with XML-escaped `<`, `>`, and `&` entities (`&lt;`, `&gt;`, `&amp;`), a `Grid` layout with right-aligned (`HorizontalAlignment="Right"`) numeric columns, and a monospace code and complexity block.
- `02-component-or-theme` declares light and dark `ResourceDictionary.ThemeDictionaries` tokens, a shared `StatusBadgeStyle` with `DataTrigger` setters for `pass`, `fail`, and `empty`, and conditional visibility triggers switching between empty state and populated `ItemsControl` rows.
- `test.sh` validates XML well-formedness and XPath structural invariants with `xmllint`.

## Trade-offs

- Resource dictionaries, declarative data templates, and trigger-based state switches keep presentation cleanly separated from imperative view models.
- Verbose XML syntax and subtle dialect differences across WPF, WinUI, and Avalonia limit drop-in portability between UI frameworks.
