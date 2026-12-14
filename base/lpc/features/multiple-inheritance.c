inherit "/std/printable";
inherit "/std/serializable";

// Document inherits print_label() -> "label" and to_bytes() -> ({ 1, 2 })
mixed *inspect_document() {
  return ({ print_label(), to_bytes() });
}
