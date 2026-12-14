@0xecbcc08044d3961f;

# The built-in embed expression bakes version.txt into the compiled schema at
# build time so runtime reads require no filesystem access.
const embeddedVersionText :Text = embed "version.txt";

struct BuildVersion {
  version @0 :Text = .embeddedVersionText;
  expectedByteLength @1 :UInt32 = 5;
}

interface VersionService {
  getVersion @0 () -> (version :Text);
}
