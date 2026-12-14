defmodule DateLiterals do
  def landing_summary do
    landing = ~D[1969-07-20]
    fields = {landing.year, landing.month, landing.day}
    next_day = Date.add(landing, 1)
    {fields, next_day}
  end
end
