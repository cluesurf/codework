import { Q_Asset } from "quantova/primitives";

contract UniqueHandle {
  entry transfer_and_close(handle1: Q_Asset<FileHandle>)
    conserves FileHandle
  {
    let handle2: Q_Asset<FileHandle> = handle1;
    let fd: u64 = handle2.id;
    burn_asset(handle2);
    // Passing handle1 here fails compile-time move-only check
    emit Closed(fd);
  }

  event Closed(fd: u64);
}
