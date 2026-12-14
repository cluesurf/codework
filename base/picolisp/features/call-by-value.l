# Evaluating arguments passes a copy while preserving caller Price
(de addTenLocally (Amount)
   (setq Amount (+ Amount 10))
   Amount )

(let Price 50
   (prinl (addTenLocally Price) " " Price) )
(bye)
