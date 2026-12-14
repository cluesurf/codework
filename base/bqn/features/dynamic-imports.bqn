# Dynamically select and load a module path at runtime using •Import
FormatValue ← {
  kind ← 𝕨
  path ← {
    kind ≡ "json" ? "./json.bqn" ;
    kind ≡ "yaml" ? "./yaml.bqn" ;
    "unknown format" ! 0
  }
  formatter ← •Import path
  formatter.Render 𝕩
}

# Calling "json" FormatValue 7 loads ./json.bqn and invokes formatter.Render 7
# Calling "yaml" FormatValue 7 loads ./yaml.bqn and invokes formatter.Render 7
FormatValue
