#include <cuda/std/variant>
#include <cstdio>

struct Circle { double radius; };
struct Rectangle { double width; double height; };
using Shape = cuda::std::variant<Circle, Rectangle>;

struct AreaVisitor {
    __host__ __device__ double operator()(const Circle& circle) const {
        return 3.141592653589793 * circle.radius * circle.radius;
    }
    __host__ __device__ double operator()(const Rectangle& rect) const {
        return rect.width * rect.height;
    }
};

__host__ __device__ double area(const Shape& shape) {
    return cuda::std::visit(AreaVisitor{}, shape);
}

int main() {
    std::printf("%.5f %.1f\n", area(Shape{Circle{2.0}}), area(Shape{Rectangle{3.0, 4.0}}));
}
