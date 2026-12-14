MODULE BrandedNominalTypes;

IMPORT Fmt;

TYPE
  UserId = BRANDED "UserId" REF INTEGER;
  OrderId = BRANDED "OrderId" REF INTEGER;

PROCEDURE MakeOrderId (raw: INTEGER): OrderId =
VAR
  identifier := NEW (OrderId);
BEGIN
  identifier^ := raw;
  RETURN identifier;
END MakeOrderId;

PROCEDURE FetchOrder (orderId: OrderId): TEXT =
BEGIN
  RETURN "order-" & Fmt.Int (orderId^);
END FetchOrder;

VAR
  order := MakeOrderId (7);
BEGIN
  (* Passing a UserId to FetchOrder is rejected statically because of BRANDED. *)
  EVAL FetchOrder (order);
END BrandedNominalTypes.
