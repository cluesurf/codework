(setv registry [])

(defclass RegistryMeta [type]
  (defn __new__ [mcs name bases namespace]
    (setv created (.__new__ (super RegistryMeta mcs) mcs name bases namespace))
    (.append registry name)
    created))

(defclass PluginA [:metaclass RegistryMeta]
  "First registered plugin.")

(defclass PluginB [:metaclass RegistryMeta]
  "Second registered plugin.")

(print registry) ; => ['PluginA', 'PluginB']
