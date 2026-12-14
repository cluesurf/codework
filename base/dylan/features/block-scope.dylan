define function scoped-totals () => (inner-total :: <integer>, outer-total :: <integer>)
  let total = 10;
  let inner-total = begin
                      let total = 25;
                      total
                    end;
  values(inner-total, total)
end function;

scoped-totals(); // 25, 10
