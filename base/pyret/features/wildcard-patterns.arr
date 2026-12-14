fun middle<A, B, C>(triple :: {A; B; C}) -> B:
  {_; y; _} = triple
  y
where:
  middle({"first"; 42; true}) is 42
end
