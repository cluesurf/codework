import { taskpool } from "@kit.ArkTS";

@Sendable
export class JobPacket {
  readonly id: number;

  constructor(id: number) {
    this.id = id;
  }
}

export class UnsafeCursor {
  offset: number = 0;
}

@Concurrent
function readPacketId(packet: JobPacket): number {
  return packet.id;
}

export async function runJob(): Promise<number> {
  const packet: JobPacket = new JobPacket(7);
  const task: taskpool.Task = new taskpool.Task(readPacketId, packet);
  return (await taskpool.execute(task)) as number;
}

// Passing a non-@Sendable UnsafeCursor across a taskpool boundary fails compile checks.
const cursor: UnsafeCursor = new UnsafeCursor();
console.log(cursor.offset);
