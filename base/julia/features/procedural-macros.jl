macro make_getters(struct_expression)
    struct_name = struct_expression.args[2]
    body_expressions = struct_expression.args[3].args
    getters = Expr[]
    for item in body_expressions
        field_name = item isa Expr && item.head == :(::) ? item.args[1] :
                     item isa Symbol ? item : nothing
        if !isnothing(field_name)
            getter_name = Symbol("get_", field_name)
            push!(getters, :($(esc(getter_name))(instance::$(esc(struct_name))) = getfield(instance, $(QuoteNode(field_name)))))
        end
    end
    return Expr(:block, esc(struct_expression), getters...)
end

@make_getters struct Point
    x::Int
    y::Int
end

point = Point(3, 8)
println("get_x -> ", get_x(point), ", get_y -> ", get_y(point))
