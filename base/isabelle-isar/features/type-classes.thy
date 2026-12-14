theory TypeClasses
  imports Main
begin

class printable =
  fixes render :: "'a \<Rightarrow> string"

instantiation bool :: printable begin
  definition render_bool :: "bool \<Rightarrow> string" where
    "render_bool b = (if b then ''true'' else ''false'')"
  instance ..
end

instantiation int :: printable begin
  definition render_int :: "int \<Rightarrow> string" where
    "render_int n = (if n = 0 then ''0'' else ''int'')"
  instance ..
end

definition formatPair :: "'a::printable \<Rightarrow> 'b::printable \<Rightarrow> string" where
  "formatPair a b = render a @ '':'' @ render b"

end
