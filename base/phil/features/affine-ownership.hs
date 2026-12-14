{-# LANGUAGE GADTs #-}
{-# LANGUAGE LinearTypes #-}

module AffineOwnership (Ticket, issueTicket, redeem, discardTicket, redeemedLabel) where

data Ticket where
  Ticket :: Int -> Ticket

issueTicket :: Int -> Ticket
issueTicket = Ticket

redeem :: Ticket %1 -> String
redeem (Ticket code) = "redeemed-" ++ show code

discardTicket :: Ticket %1 -> ()
discardTicket (Ticket _) = ()

redeemedLabel :: String
redeemedLabel = redeem (issueTicket 42)

-- Reusing a moved Ticket fails linear multiplicity checking:
-- reuseAfterMove :: Ticket %1 -> (String, String)
-- reuseAfterMove ticket = (redeem ticket, redeem ticket)
