export type Shape =
  | { readonly kind: "circle"; readonly radius: number }
  | { readonly kind: "rectangle"; readonly width: number; readonly height: number };

export function area(shape: Shape): number {
  switch (shape.kind) {
    case "circle":
      return Math.PI * shape.radius * shape.radius;
    case "rectangle":
      return shape.width * shape.height;
  }
}

console.log(Number(area({ kind: "circle", radius: 2.0 }).toFixed(5)));
console.log(area({ kind: "rectangle", width: 3.0, height: 4.0 }));
