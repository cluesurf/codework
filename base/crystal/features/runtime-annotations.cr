annotation Route
end

class HealthController
  @[Route(path: "/health")]
  def health_check : String
    "ok"
  end

  def route_for(method_name : String) : String?
    {% begin %}
      case method_name
      {% for method in @type.methods %}
        {% ann = method.annotation(Route) %}
        {% if ann %}
          when {{method.name.stringify}}
            {{ann[:path]}}
        {% end %}
      {% end %}
      else
        nil
      end
    {% end %}
  end
end

controller = HealthController.new
puts controller.route_for("health_check")
