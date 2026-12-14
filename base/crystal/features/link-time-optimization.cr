# Enable LLVM LTO across compiled object units:
# crystal build --release --link-flags="-flto" main_unit.cr
module MathUnit
  def self.double_val(x : Int32) : Int32
    x * 2
  end
end

puts MathUnit.double_val(21)
