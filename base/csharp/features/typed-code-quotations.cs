using System;
using System.Linq.Expressions;

int left = 2;
int middle = 3;
int right = 4;
Expression<Func<int>> quotation = () => left + middle * right;

string topOperator = quotation.Body is BinaryExpression binary
    ? binary.NodeType.ToString()
    : "unknown";
int evaluated = quotation.Compile()();

Console.WriteLine($"{topOperator} -> {evaluated}");
