actor MessagingDemo {
  type EchoActor = actor {
    ping : () -> async Text;
  };

  // Identical async call syntax targets both local and remote canisters.
  func sendPing(target : EchoActor) : async Text {
    await target.ping()
  };

  public func pingBoth() : async (Text, Text) {
    let localEcho : EchoActor = actor("aaaaa-aa");
    let remoteEcho : EchoActor = actor("rrkah-fqaaa-aaaaa-aaaaq-cai");
    let localReply : Text = await sendPing(localEcho);
    let remoteReply : Text = await sendPing(remoteEcho);
    (localReply, remoteReply)
  };
};
