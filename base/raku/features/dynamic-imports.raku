sub format-value(Str $kind, $value) {
    my Str $module-name = $kind eq 'json' ?? 'Format::Json' !! 'Format::Yaml';
    require ::($module-name);
    my &render = ::("{$module-name}::&render");
    render($value)
}

# Loads Format::Json or Format::Yaml only when the branch runs:
# format-value('json', 7) -> "7"
# format-value('yaml', 7) -> "7\n"
say &format-value.defined ?? 'ready' !! 'missing';
