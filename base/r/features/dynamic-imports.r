format_value <- function(kind, value) {
  module_path <- if (kind == "json") "./json.r" else "./yaml.r"
  module_environment <- new.env(parent = globalenv())
  source(module_path, local = module_environment)
  module_environment$render(value)
}

# For installed packages, R also loads namespaces at runtime with loadNamespace():
# namespace <- loadNamespace(package_name)
# getExportedValue(namespace, "render")(value)
# format_value("json", 7) -> "7"
# format_value("yaml", 7) -> "7\n"
