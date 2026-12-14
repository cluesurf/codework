REGISTRY = []

class RegistryBase
  class << self
    def inherited(subclass)
      super
      REGISTRY << subclass.name
    end
  end
end

class PluginA < RegistryBase; end
class PluginB < RegistryBase; end

p REGISTRY
