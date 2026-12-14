fn format_value(kind, x) {
    let module_path = if kind == "json" { "./json" } else { "./yaml" };
    import module_path as formatter;
    formatter::render(x)
}

let output = format_value("json", #{ ok: true });
print(output);
