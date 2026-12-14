import { Q_Asset } from "quantova/primitives";

contract HandleManager {
  entry use_and_close(handle: Q_Asset<FileHandle>)
    conserves FileHandle
  {
    let descriptor: u64 = handle.id;
    closeHandle(handle);
    // Using handle again or omitting closeHandle fails linear analysis
    emit HandleClosed(descriptor);
  }

  fn closeHandle(handle: Q_Asset<FileHandle>)
    conserves FileHandle
  {
    burn_asset(handle);
  }

  event HandleClosed(fd: u64);
}
