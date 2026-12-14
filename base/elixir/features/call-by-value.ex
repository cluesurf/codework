defmodule CallByValue do
  def add_ten_locally(amount) do
    amount = amount + 10
    amount
  end

  def demo do
    price = 50
    updated = add_ten_locally(price)
    {updated, price}
  end
end
