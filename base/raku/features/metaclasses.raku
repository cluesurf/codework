my @registry;

class RegistryMeta is Metamodel::ClassHOW {
    method compose(Mu $type, *%_) {
        @registry.push(self.name($type));
        callsame;
    }
}

my \PluginA = RegistryMeta.new_type(name => 'PluginA');
PluginA.^compose;

my \PluginB = RegistryMeta.new_type(name => 'PluginB');
PluginB.^compose;

say @registry.raku;
