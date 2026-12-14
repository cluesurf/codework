dnl Top-level macro directives execute in source order without a main entry
define(`total', eval(6 * 7))dnl
total
