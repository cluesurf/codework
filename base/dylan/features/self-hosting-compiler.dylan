Module: bootstrap-check

// Open Dylan's dfmc compiler is written in Dylan itself.
define function verify-fixpoint (stage2-path :: <string>, stage3-path :: <string>)
 => (identical :: <boolean>)
  run-application("dylan-compiler -build dylan-compiler.lid");
  let stage2 = with-open-file (s = stage2-path) read-to-end(s) end;
  let stage3 = with-open-file (s = stage3-path) read-to-end(s) end;
  stage2 = stage3
end function;
