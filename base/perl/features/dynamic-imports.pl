use v5.40;

sub format_value($kind, $value) {
    my $module = $kind eq "json" ? "Format::Json" : "Format::Yaml";
    (my $file = "$module.pm") =~ s{::}{/}g;
    require $file;
    return $module->can("render")->($value);
}

# Loads Format/Json.pm or Format/Yaml.pm only when the branch runs:
# format_value("json", 7) -> "7"
# format_value("yaml", 7) -> "7\n"
say defined(&format_value) ? "ready" : "missing";
