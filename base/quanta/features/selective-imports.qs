import { min, max } from "stats";

contract StatsCheck {
  entry verify_bounds() {
    let low: i64 = min(3, 7);
    let high: i64 = max(3, 7);
    guard low == 3;
    guard high == 7;
    // abs(-3) is an unbound-name error because abs was not imported
  }
}
