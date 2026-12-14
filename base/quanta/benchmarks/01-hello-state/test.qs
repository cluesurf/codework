import { HelloState } from "./code.qs";

contract HelloStateVerification {
  state {
    owner: Q_Address;
    expected_greeting: string;
    expected_version: u64 limits(1..=1000);
    greeting: string;
    version: u64 limits(1..=1000);
    checks_passed: u64 limits(0..=1000);
  }

  genesis {
    owner = deployer;
    expected_greeting = "Hello, world!";
    expected_version = 1;
    greeting = "Hello, world!";
    version = 1;
    checks_passed = 0;
  }

  entry verify_initial_state()
    reads(greeting, version, expected_greeting, expected_version)
    writes(checks_passed)
  {
    guard greeting == expected_greeting;
    guard version == expected_version;
    checks_passed = checked(checks_passed + 1);
    emit StateVerified(greeting, version, checks_passed);
  }

  entry verify_deterministic_reads()
    reads(greeting, version)
    writes(checks_passed)
  {
    let first = greeting;
    let second = greeting;
    guard first == second;
    guard version == 1;
    checks_passed = checked(checks_passed + 1);
    emit StateVerified(first, version, checks_passed);
  }

  entry verify_owner_update(order: UpdateGreetingOrder signed by owner)
    reads(owner, version)
    writes(greeting, checks_passed)
  {
    guard order.next_greeting == "Hello, state!";
    greeting = order.next_greeting;
    guard greeting == "Hello, state!";
    checks_passed = checked(checks_passed + 1);
    emit StateVerified(greeting, version, checks_passed);
  }

  event StateVerified(message: string, version: u64, passed: u64);
}
