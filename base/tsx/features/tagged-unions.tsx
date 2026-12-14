export type Shape =
  | { readonly tag: "circle"; readonly radius: number }
  | { readonly tag: "rect"; readonly width: number; readonly height: number };

export function area(shape: Shape): number {
  switch (shape.tag) {
    case "circle":
      return Math.PI * shape.radius * shape.radius;
    case "rect":
      return shape.width * shape.height;
    default: {
      const unreachable: never = shape;
      return unreachable;
    }
  }
}

console.log(Number(area({ tag: "circle", radius: 2.0 }).toFixed(5)));
console.log(area({ tag: "rect", width: 3.0, height: 4.0 }));
