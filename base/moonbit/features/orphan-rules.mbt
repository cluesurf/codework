struct LocalInt(Int)

// Allowed: implementing built-in trait Show for a local type LocalInt.
impl Show for LocalInt with output(self, logger) {
  logger.write_string("LocalInt(\{self.0})")
}

// Rejected by MoonBit's orphan rule: implementing an external trait for an external type.
// impl Show for Array[Int] with output(self, logger) { logger.write_string("array") }

fn main {
  println(LocalInt(7))
}
