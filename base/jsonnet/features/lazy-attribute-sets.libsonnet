local config = {
  ok: 42,
  unused: error 'boom',
};

// Selecting only `ok` never forces `unused` or triggers its error.
{
  ok: config.ok,   // 42
}
