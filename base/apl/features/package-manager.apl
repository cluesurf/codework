⍝ Tatin manages APL packages via apl-package.json:
⍝   { "name": "hello-demo", "version": "1.0.0", "source": "src" }
⍝ Build with: ]Tatin.BuildPackage .
:Namespace HelloDemo
  Greet ← {'Hello from hello-demo!'}
:EndNamespace

msg ← HelloDemo.Greet 0
