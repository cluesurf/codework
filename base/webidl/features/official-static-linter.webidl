// Validated by webidl2 / WPT IDL harness for naming, types, and extended attributes
[Exposed=(Window, Worker)]
interface LintTarget {
  readonly attribute boolean flag;
  boolean isEnabled(boolean flag);
};
