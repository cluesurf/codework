contract HelloState {
  state {
    owner: Q_Address;
    greeting: string;
    version: u64 limits(1..=1000);
  }

  genesis {
    owner = deployer;
    greeting = deploy_params.initial_greeting;
    version = 1;
  }

  entry read_greeting()
    reads(greeting, version)
  {
    emit GreetingRead(greeting, version);
  }

  entry update_greeting(order: UpdateGreetingOrder signed by owner)
    reads(owner, version)
    writes(greeting)
  {
    guard order.next_greeting != "";
    greeting = order.next_greeting;
    emit GreetingUpdated(greeting, version);
  }

  event GreetingRead(message: string, version: u64);
  event GreetingUpdated(message: string, version: u64);
}
