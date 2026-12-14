import kdrag as kd
import kdrag.smt as smt

Shape = kd.Inductive("Shape")
Shape.declare("Circle", ("radius", smt.RealSort()))
Shape.declare("Rectangle", ("width", smt.RealSort()), ("height", smt.RealSort()))
Shape = Shape.create()

s = smt.Const("s", Shape)
area = kd.define(
    "area",
    [s],
    smt.If(
        Shape.is_Circle(s),
        smt.RealVal("3.14159265") * Shape.radius(s) * Shape.radius(s),
        Shape.width(s) * Shape.height(s),
    ),
)

rect_thm = kd.prove(area(Shape.Rectangle(3, 4)) == 12, by=[area.defn])
assert rect_thm.thm.eq(area(Shape.Rectangle(3, 4)) == 12)
