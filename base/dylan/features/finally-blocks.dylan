define function run-with-cleanup (should-fail :: <boolean>, log :: <stretchy-vector>) => ()
  block ()
    add!(log, "open");
    if (should-fail)
      error("operation failed");
    end if;
  cleanup
    add!(log, "closed");
  end block;
end function;
