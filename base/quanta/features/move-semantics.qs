import { Q_Asset } from "quantova/primitives";

contract OwnershipTransfer {
  fn consume(token: Q_Asset<MessageBuffer>) -> u64
    conserves MessageBuffer
  {
    let size: u64 = token.amount;
    burn_asset(token);
    return size;
  }

  entry send_once(buffer: Q_Asset<MessageBuffer>)
    conserves MessageBuffer
  {
    let used: u64 = consume(buffer);
    // Reading buffer after move is rejected statically
    emit BufferConsumed(used);
  }

  event BufferConsumed(bytes: u64);
}
