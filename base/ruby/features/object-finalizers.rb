class ResourceHandle
  def self.release_callback(cleanup_log)
    proc { cleanup_log << "released" }
  end

  def initialize(cleanup_log)
    ObjectSpace.define_finalizer(self, self.class.release_callback(cleanup_log))
  end
end

def allocate_and_drop(cleanup_log)
  ResourceHandle.new(cleanup_log)
  nil
end

cleanup_log = []
allocate_and_drop(cleanup_log)
GC.start(full_mark: true, immediate_sweep: true)
p cleanup_log
