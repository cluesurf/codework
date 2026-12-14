// Object fields in Jsonnet are evaluated lazily on first read and memoized.
local report = {
  summary: std.trace('computed summary once', 'total=42'),
  unused: error 'never evaluated unless accessed',
};

{
  firstRead: report.summary,    // "total=42" (evaluates summary once)
  secondRead: report.summary,   // "total=42" (reuses cached thunk)
}
