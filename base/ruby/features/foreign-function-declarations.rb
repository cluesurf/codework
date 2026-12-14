require "fiddle"
require "fiddle/import"

module LibC
  extend Fiddle::Importer
  dlload(RUBY_PLATFORM.include?("darwin") ? "libSystem.B.dylib" : "libc.so.6")
  extern "int abs(int)"
end

puts LibC.abs(-42)
puts LibC.abs(17)
