contract FeeRegistry {
  state {
    owner: Q_Address;
    fee: u64 limits(0..=1000);
  }

  genesis {
    owner = deployer;
    fee = 10;
  }

  entry setFee(order: SetFeeOrder signed by owner)
    reads(owner)
    writes(fee)
  {
    guard caller == owner;
    fee = order.new_fee;
    emit FeeUpdated(fee);
  }

  event FeeUpdated(fee: u64);
}
