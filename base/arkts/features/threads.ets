import { taskpool } from "@kit.ArkTS";

@Concurrent
function sumSlice(values: number[]): number {
  let total: number = 0;
  for (const value of values) {
    total += value;
  }
  return total;
}

export async function threadedSum(left: number[], right: number[]): Promise<number> {
  const slots: [number, number] = [0, 0];
  const leftTask: taskpool.Task = new taskpool.Task(sumSlice, left);
  const rightTask: taskpool.Task = new taskpool.Task(sumSlice, right);
  const partials: number[] = (await Promise.all([
    taskpool.execute(leftTask),
    taskpool.execute(rightTask),
  ])) as number[];
  slots[0] = partials[0];
  slots[1] = partials[1];
  return slots[0] + slots[1];
}

threadedSum([1, 2, 3], [4, 5, 6]).then((total: number): void => {
  console.log(total);
});
