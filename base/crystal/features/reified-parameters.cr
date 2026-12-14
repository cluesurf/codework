def filter_by_type(items : Array(Int32 | String), target : T.class) : Array(T) forall T
  result = [] of T
  items.each do |item|
    result << item if item.is_a?(T)
  end
  result
end

mixed = [1, "red", 2, "blue"] of Int32 | String
puts filter_by_type(mixed, String).inspect
puts filter_by_type(mixed, Int32).inspect
