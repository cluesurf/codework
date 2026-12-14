define function check-flags () => (ready-ok :: <boolean>, fail-or :: <boolean>)
  let is-ready :: <boolean> = #t;
  let has-error :: <boolean> = #f;
  // <boolean> enforces strict #t/#f typing, rejecting integers such as 1.
  values(is-ready & ~has-error, ~is-ready | has-error)
end function;

check-flags(); // #t, #f
