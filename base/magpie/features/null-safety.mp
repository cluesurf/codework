module geo.lookup
exports { @find_city, @city_or_unknown }
imports { }
digest "0000000000000000"

enum TOptionStr { Some { value: str }, None }

fn @find_city(code: str) -> TOptionStr {
bb0:
  %is_bky: bool = str.eq { lhs=%code, rhs=const.str "BKY" }
  cbr %is_bky bb_hit bb_miss
bb_hit:
  ret enum.new TOptionStr::Some { value=const.str "Berkeley" }
bb_miss:
  ret enum.new TOptionStr::None { }
}

fn @city_or_unknown(code: str) -> str {
bb0:
  %found: TOptionStr = call @find_city { code=%code }
  ret match %found { TOptionStr::Some { value } => %value, TOptionStr::None => const.str "unknown" }
}
