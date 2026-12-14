module SealedTraitsAndTypeClasses (Card (..), Cash (..), PaymentKind (..), describePayment) where

-- Leaving Sealed unexported prevents external modules from adding instances.
class Sealed a

class Sealed a => PaymentKind a where
  paymentLabel :: a -> String

data Card = Card
data Cash = Cash

instance Sealed Card
instance Sealed Cash

instance PaymentKind Card where paymentLabel Card = "card"
instance PaymentKind Cash where paymentLabel Cash = "cash"

describePayment :: PaymentKind a => a -> String
describePayment = paymentLabel

main :: IO ()
main = do
  putStrLn (describePayment Card)
  putStrLn (describePayment Cash)
