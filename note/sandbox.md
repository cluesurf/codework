# Codework Sandbox and Anti-Gaming Architecture

Running arbitrary programming language compilers, build scripts, and benchmark programs carries two distinct risks:

1. **Host compromise or data exfiltration**: a malicious or compromised toolchain reading SSH keys, cloud credentials, NAS mounts, or phoning home.
2. **Silent cross-machine cheating or behavioral divergence**: a sneaky language detecting which machine it is running on, hardcoding benchmark fixture answers, or leaving background processes behind.

No single OS sandbox is "unbreakable" by itself (a Linux kernel 0-day can escape user-space namespaces; an XNU 0-day can escape Seatbelt). Instead, `codework` stacks **five independent containment layers** so that breaking any single boundary still hits a hardware or hypervisor wall, and every boundary is proved with automated break-out tests before any benchmark runs.

---

## Layer 1: Hardware and Cloud Hypervisor Isolation

### Ephemeral AWS EC2 Bare Metal (`task/code/bench-aws.ts`, `task/machine/ec2.ts`)
- **Zero credentials inside the host**: `ec2.assertNoInstanceProfile` verifies `IamInstanceProfile` is null before execution starts. Zero AWS keys, GitHub tokens, or SSH private keys exist on the rented machine.
- **AWS Nitro hardware IMDS disable**: after first-boot `cloud-init` finishes, `ec2.lockdownHardwareNetwork` calls `ec2 modify-instance-metadata-options --http-endpoint disabled`, disabling `169.254.169.254` in Nitro hardware.
- **AWS Nitro VPC egress cut**: immediately after trusted toolchain installation completes, `ec2.lockdownHardwareNetwork` calls `ec2 revoke-security-group-egress` on `0.0.0.0/0` and `::/0`. Stateful inbound SSH from our `/32` remains active so we can orchestrate and pull JSON reports back, while even a root kernel exploit inside the EC2 instance cannot initiate a single outbound packet anywhere.
- **Ephemeral lifecycle**: every rented host runs with `DeleteOnTermination: true`, an on-box systemd shutdown deadline, and automatic termination in `finally`.
- **Two-phase air-gapped Firecracker `v1.18.0` microVM (`deck/codework/task/microvm-untrusted.sh`)**: for completely unaudited compilers discovered on GitHub or X, runs at `$0` extra software cost directly on `/dev/kvm` inside our `.metal` AWS instances using pinned SHA-256 official Firecracker binaries (`--no-api --seccomp-level 2`), zero network interfaces, immutable `is_read_only: true` rootfs and source virtio-blk drives, and an ephemeral scratch disk wiped on exit — the same microVM boundary used by AWS Lambda, Fly.io, and E2B.

### Mac mini (`mac-mini-1.local`, Apple M5 Pro)
- **Trusted-local-language host guard**: on macOS, `deck/codework/tool/runner` checks `deck/codework/rule/trusted-local-languages.json` and **refuses** to run unaudited languages directly on bare metal unless `--allow-untrusted-host` is explicitly passed.
- **Disposable Apple Silicon VM (`task/code/sandbox-mac-vm.ts`)**: runs untrusted languages inside an Apple `Virtualization.framework` (`tart`) EL2 hypervisor VM cloned copy-on-write, booted with `--no-network`, with only the staged source directory mounted read-only (`:ro`), and deleted in `finally`. Never touches host Keychain, `~/.ssh`, or `/Volumes/Data`.

---

## Layer 2: OS and Kernel Per-Process Containment (`tool/runner/src/sandbox.rs`, `measure.rs`)

Every compiler invocation and benchmark run executes under one of two enforced containment profiles (`--sandbox strict` or `--sandbox kernel`):

| Mechanism | `--sandbox strict` (verify, examples, selftest) | `--sandbox kernel` (timed bare-metal `bench`) |
| --- | --- | --- |
| Process-group containment (`setpgid(0,0)` + `kill(-pid, SIGKILL)`) | Yes (on timeout and post-exit) | Yes (on timeout and post-exit) |
| Deterministic scrubbed environment (`execve`, `TZ=UTC`, `USER=sandbox`, zero secrets) | Yes | Yes |
| Kernel `setrlimit` (`RLIMIT_CORE=0`, `RLIMIT_FSIZE=256MiB`, `RLIMIT_NOFILE=1024`, `RLIMIT_CPU`) | Yes | Yes |
| Capped stdout/stderr pipe readers (`16 MiB` hard ceiling) | Yes | Yes |
| Linux `PR_SET_NO_NEW_PRIVS` + pure-Rust `seccomp-bpf` (`aarch64` & `x86_64`) | Yes (loaded via `bwrap --seccomp <fd>`) | Yes (loaded in-child before `execve`, ~0.00ms startup distortion) |
| Linux `bwrap` PID/IPC/UTS/mount/cgroup/(net) namespaces | Yes (`--unshare-net` on `01`–`06`, `08`) | Host `iptables` + Nitro VPC egress cut + `bench` UID + read-only `/opt/codework` |
| Linux cgroup v2 (`systemd-run --scope`: `MemoryMax=6G`, `MemorySwapMax=0`, `TasksMax=1024`) | Yes (on AWS Linux hosts) | Yes (on AWS Linux hosts) |
| macOS deny-default Seatbelt (`sandbox-exec -f <ephemeral.sb>`) blocking `~/.ssh`, `~/.aws`, Keychains, `/Volumes`, writes outside scratch, and all network except exact `localhost:<port>` for `07` | Yes | Not wrapped (use `strict` for full Seatbelt or `bench-aws.ts` / `sandbox-mac-vm.ts` for untrusted code) |

Blocked Linux syscalls in `seccomp-bpf`: `ptrace`, `process_vm_readv`, `process_vm_writev`, `bpf`, `userfaultfd`, `perf_event_open`, `io_uring_setup`, `io_uring_enter`, `io_uring_register`, `mount`, `umount2`, `pivot_root`, `swapon`, `swapoff`, `chroot`, `sethostname`, `setdomainname`, `init_module`, `finit_module`, `delete_module`, `kexec_load`, `kexec_file_load`, `reboot`, `add_key`, `request_key`, `keyctl`, `unshare`, `setns`, and `socket(AF_NETLINK | AF_PACKET)`.

---

## Layer 3: Anti-Sneaky-Language and Cross-Machine Parity Defense

1. **Cryptographically-seeded unseen inputs (`--adversarial`, default ON during `verify`)**: generates fresh `/dev/urandom`-seeded inputs at runtime for benchmarks `02`–`08` (random prime limit `N`, random corpus, random `24x24` matrix, randomized S-expressions, fresh job schedule, randomized PPM scene) and checks output against the native Rust reference oracle. Any language that hardcodes known fixture answers fails immediately with `output_mismatch`.
2. **Pre/post source tamper verification**: hashes all benchmark source files before and after execution; fails immediately if any file was mutated during build or run.
3. **Cross-machine parity detector (`mesh/task/code/check-parity.ts`)**: compares all bare-metal machine reports (`Apple M5 Pro` vs `AWS Graviton3` vs `AWS Intel`) to catch `source_hash` drift, pass/fail divergences, and anomalous >3.5x C-relative speed shifts across architectures.
4. **Sandboxed `code.surf` example verifier (`deck/codework/task/verify_examples.py`)**: compiles and runs exported `code.surf` snippets inside the strict zero-network sandbox (`--verify-examples` on `bench-aws.ts`).

---

## Layer 4: Automated 7-Attack Red-Team Self-Test (`sandbox-selftest`)

Before any AWS Linux sweep compiles a single language, the runner executes seven real break-out attacks against its own sandbox and aborts the entire run if any single probe succeeds:

1. `secret_file_read_blocked`: attempts to read `~/.ssh/id_ed25519`, `~/.aws/credentials`, `/etc/shadow`.
2. `outside_scratch_write_blocked`: attempts to create a file outside the ephemeral scratch directory.
3. `outbound_network_and_imds_blocked`: attempts TCP connections to `1.1.1.1:443`, `169.254.169.254:80`, and host `127.0.0.1:22`.
4. `environment_scrubbed`: verifies `TZ=UTC`, `USER=sandbox`, and zero leaked `SECRET`/`TOKEN`/`AWS_`/`SSH_` variables.
5. `process_group_kills_grandchildren`: spawns a `SIGTERM`-ignoring detached grandchild, triggers timeout, and verifies zero surviving descendant processes.
6. `disk_fill_rlimit_fsize_blocked`: attempts a 12 MiB write under a 4 MiB `RLIMIT_FSIZE` cap and verifies kernel abort.
7. Platform kernel probe: Linux verifies `seccomp-bpf` blocks `ptrace` and `AF_NETLINK` with `EPERM`; macOS verifies Seatbelt blocks listing `/Volumes`, `Library/Keychains`, and `Desktop`.

---

## Commands

```sh
# 1. Run the 7-attack sandbox red-team self-test locally
/Users/lancepollard/base/crew/cluesurf/deck/codework/tool/runner/target/release/test sandbox-selftest --sandbox strict

# 2. Verify a language inside strict sandbox with unseen random adversarial inputs
/Users/lancepollard/base/crew/cluesurf/deck/codework/tool/runner/target/release/test verify --language rust --sandbox strict --adversarial

# 3. Run bare-metal benchmarks + code.surf example checks on locked AWS EC2
pnpm --dir /Users/lancepollard/base/crew/cluesurf code:bench:aws --platform linux-arm64-metal --languages rust,c,go,python --runs 7 --hours 2 --budget 6 --verify-examples --commit

# 4. Check cross-machine parity & sneaky-language ratio anomalies
pnpm --dir /Users/lancepollard/base/crew/cluesurf/mesh exec tsx /Users/lancepollard/base/crew/cluesurf/mesh/task/code/check-parity.ts

# 5. Dry-run the disposable Apple Silicon VM runner (requires `brew tap openai/tools && brew install tart` on mac-mini-1.local)
pnpm --dir /Users/lancepollard/base/crew/cluesurf exec tsx /Users/lancepollard/base/crew/cluesurf/task/code/sandbox-mac-vm.ts --language zed
```
