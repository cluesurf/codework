section math :=
  def square (x : Nat) : Nat := mul x x

  section test :=
    def checkSquare : Id Nat (square 4) 16 := refl 16
  end
end

def area : Nat := math.square 5
