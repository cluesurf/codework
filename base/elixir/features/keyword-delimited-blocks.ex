defmodule KeywordDelimitedBlocks do
  def classify_sign(number) do
    if number > 0 do
      "positive"
    else
      if number < 0 do
        "negative"
      else
        "zero"
      end
    end
  end
end
