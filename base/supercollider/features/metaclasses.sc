RegistryMeta {
    classvar <registry;

    *initClass {
        registry = this.subclasses.collect({ |cls| cls.name.asString });
    }
}

PluginA : RegistryMeta {}
PluginB : RegistryMeta {}

// RegistryMeta.registry -> ["PluginA", "PluginB"] before any instance exists.
