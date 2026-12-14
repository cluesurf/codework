⍝ Dfns inside a namespace resolve outer bindings from their definition site.
:Namespace LexScope
  base ← 10
  AddBase ← {⍵ + base}
:EndNamespace

Caller ← {
  base ← 100
  LexScope.AddBase ⍵
}

result ← Caller 5   ⍝ 15
