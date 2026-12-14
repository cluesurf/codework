define generic area-for-kind (kind :: <symbol>, shape :: <table>)
 => (result :: <integer>);

define method area-for-kind (kind == #"circle", shape :: <table>) => (r :: <integer>)
  let radius = shape[#"radius"];
  3 * radius * radius
end method;

define method area-for-kind (kind == #"square", shape :: <table>) => (r :: <integer>)
  let side = shape[#"side"];
  side * side
end method;

define function area (shape :: <table>) => (r :: <integer>)
  area-for-kind(shape[#"kind"], shape)
end function;
