section text :=
  -- Narya exposes no ambient clock, filesystem, or environment primitives
  def normalize_name (s : String) : String :=
    trim s
end

def cleaned : String := text.normalize_name " Ada "
