class RegistryMeta {
  static init() { __registry = [] }
  static register(cls) { __registry.add(cls.name) }
  static registry { __registry }
}

RegistryMeta.init()

class PluginA {}
RegistryMeta.register(PluginA)

class PluginB {}
RegistryMeta.register(PluginB)

System.print(RegistryMeta.registry)
System.print(PluginA.type.name)
