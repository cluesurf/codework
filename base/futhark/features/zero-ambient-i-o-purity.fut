-- Futhark has zero ambient I/O primitives: no clock, filesystem, network,
-- or environment access can be called from any module.
module PureText = {
  def to_lower (c: u8) : u8 =
    if c >= 'A' && c <= 'Z' then c + 32 else c

  def normalize_name [n] (raw: [n]u8) : []u8 =
    let start = loop i = 0i64 while i < n && raw[i] == ' ' do i + 1
    let stop = loop j = n while j > start && raw[j - 1] == ' ' do j - 1
    in map to_lower raw[start:stop]
}

entry main : []u8 =
  PureText.normalize_name " Ada "
