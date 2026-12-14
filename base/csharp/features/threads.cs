using System;
using System.Linq;
using System.Threading;

int[] left = [1, 2, 3];
int[] right = [4, 5, 6];
int leftSum = 0;
int rightSum = 0;

var threadLeft = new Thread(() => leftSum = left.Sum());
var threadRight = new Thread(() => rightSum = right.Sum());

threadLeft.Start();
threadRight.Start();
threadLeft.Join();
threadRight.Join();

Console.WriteLine(leftSum + rightSum);
