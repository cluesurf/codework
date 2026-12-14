class ResourceHandle
  def initialize(@cleanup_log : Array(String))
  end

  def finalize
    @cleanup_log << "released"
  end
end

def allocate_transient(log : Array(String)) : Nil
  ResourceHandle.new(log)
  nil
end

cleanup_log = [] of String
allocate_transient(cleanup_log)
GC.collect

puts cleanup_log.inspect
