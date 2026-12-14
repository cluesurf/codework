message(0x01) OrderEvent {
    orderId: Int as uint64;
    sku: String;
    quantity: Int as uint32;
}

fun roundTripOrder(): OrderEvent {
    let original: OrderEvent = OrderEvent{
        orderId: 9001,
        sku: "TON-BOX",
        quantity: 4,
    };
    let encoded: Cell = original.toCell();
    return OrderEvent.fromCell(encoded);
}
