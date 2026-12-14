library "direct_c_header_import";
import Cpp library "<math.h>";

fn SquareRootOfEightyOne() -> f64 {
  return Cpp.sqrt(81.0);
}
