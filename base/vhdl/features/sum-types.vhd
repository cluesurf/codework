-- Workaround: model tagged sum types with an enum discriminant and record fields.
package sum_types_demo is
    type shape_kind is (circle_kind, rectangle_kind);
    type shape_t is record
        kind   : shape_kind;
        radius : real;
        width  : real;
        height : real;
    end record shape_t;

    function make_circle(radius : real) return shape_t;
    function make_rectangle(width, height : real) return shape_t;
    function area(shape : shape_t) return real;
    constant circle_area    : real;
    constant rectangle_area : real;
end package sum_types_demo;

package body sum_types_demo is
    function make_circle(radius : real) return shape_t is
    begin
        return (kind => circle_kind, radius => radius, width => 0.0, height => 0.0);
    end function make_circle;

    function make_rectangle(width, height : real) return shape_t is
    begin
        return (kind => rectangle_kind, radius => 0.0, width => width, height => height);
    end function make_rectangle;

    function area(shape : shape_t) return real is
    begin
        case shape.kind is
            when circle_kind    => return 3.141592653589793 * shape.radius * shape.radius;
            when rectangle_kind => return shape.width * shape.height;
        end case;
    end function area;

    constant circle_area    : real := area(make_circle(2.0));
    constant rectangle_area : real := area(make_rectangle(3.0, 4.0));
end package body sum_types_demo;
