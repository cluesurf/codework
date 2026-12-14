module EqualityTransport

import Data.Vect

transportVec : (eq : n = m) -> Vect n Int -> Vect m Int
transportVec eq vec = replace {p = \k => Vect k Int} eq vec

aligned : Vect 3 Int
aligned = transportVec (the (2 + 1 = 3) Refl) [10, 20, 30]
